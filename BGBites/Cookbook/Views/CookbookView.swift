import SwiftUI

struct CookbookView: View {
    @Environment(RecipesViewModel.self) private var recipesVM

    @State private var selectedCategory: RecipeCategory? = nil
    @State private var selectedRecipe: Recipe? = nil

    private var filteredSaved: [Recipe] {
        guard let selectedCategory else { return recipesVM.savedRecipes }
        return recipesVM.savedRecipes.filter { $0.category == selectedCategory }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color.bgPink.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("My cookbook")
                                .font(.custom("VampiroOne-Regular", size: 34))
                                .foregroundColor(.bgBrown)

                            Text("\(filteredSaved.count) \(filteredSaved.count == 1 ? "dish" : "dishes") saved")
                                .font(.custom("Poppins-Regular", size: 14))
                                .foregroundColor(.bgBrown.opacity(0.8))
                        }

                        Spacer()

                        Menu {
                            Button("All") { selectedCategory = nil }
                            ForEach(RecipeCategory.allCases, id: \.self) { cat in
                                Button(cat.rawValue) { selectedCategory = cat }
                            }
                        } label: {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                                .font(.system(size: 26))
                                .foregroundColor(.bgBrown)
                                .padding(8)
                                .background(Circle().fill(Color.white))
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    if filteredSaved.isEmpty {
                        Spacer()
                        VStack(spacing: 8) {
                            Image(systemName: "bookmark")
                                .font(.system(size: 36))
                            Text("No saved recipes yet")
                                .font(.custom("Poppins-SemiBold", size: 18))
                            Text("Tap the bookmark icon on any recipe to save it here.")
                                .font(.custom("Poppins-Regular", size: 14))
                                .multilineTextAlignment(.center)
                        }
                        .foregroundColor(.bgBrown.opacity(0.75))
                        .padding(.horizontal, 40)
                        .frame(maxWidth: .infinity)
                        Spacer()
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 20) {
                                ForEach(filteredSaved) { recipe in
                                    Button {
                                        selectedRecipe = recipe
                                    } label: {
                                        savedCard(recipe)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 16)
                            .padding(.bottom, 120)
                        }
                    }
                }
            }
            .navigationDestination(item: $selectedRecipe) { recipe in
                RecipeDetailView(recipe: recipe)
            }
        }
    }

    private func savedCard(_ recipe: Recipe) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                Color.clear
                    .frame(height: 150)
                    .overlay(
                        Image(recipe.imageName)
                            .resizable()
                            .scaledToFill()
                    )
                    .clipped()

                Button {
                    recipesVM.toggleSaved(recipe)
                } label: {
                    Image(systemName: "bookmark.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.bgBrown)
                        .padding(10)
                        .background(Circle().fill(Color.white.opacity(0.92)))
                }
                .padding(12)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.category.badgeText)
                    .font(.custom("Poppins-SemiBold", size: 11))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Capsule().fill(Color.bgBrown))

                Text(recipe.name)
                    .font(.custom("Poppins-SemiBold", size: 18))

                HStack(spacing: 6) {
                    Image(systemName: "clock")
                    Text("\(recipe.prepTime)  ·  \(recipe.difficulty)")
                }
                .font(.custom("Poppins-Regular", size: 13))
            }
            .foregroundColor(.bgBrown)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(Color.white)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.15), radius: 6, y: 4)
    }
}

#Preview {
    CookbookView()
        .environment(RecipesViewModel())
}
