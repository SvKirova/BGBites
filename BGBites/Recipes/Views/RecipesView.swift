import SwiftUI

struct RecipesView: View {
    @Environment(RecipesViewModel.self) private var recipesVM

    private let categories = ["All", "Soups", "Salads", "Main Dishes", "Desserts"]

    @State private var selectedCategory = "All"
    @State private var selectedRecipe: Recipe? = nil

    private var filteredRecipes: [Recipe] {
        if selectedCategory == "All" {
            return recipesVM.recipes
        }
        return recipesVM.recipes.filter { $0.category.rawValue == selectedCategory }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color.bgPink.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 0) {
                    Text("Recipes")
                        .font(.custom("VampiroOne-Regular", size: 34))
                        .foregroundColor(.bgBrown)
                        .padding(.horizontal, 20)
                        .padding(.top, 20)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(categories, id: \.self) { category in
                                Button {
                                    selectedCategory = category
                                } label: {
                                    Text(category)
                                        .font(.custom(selectedCategory == category ? "Poppins-SemiBold" : "Poppins-Regular", size: 16))
                                        .foregroundColor(selectedCategory == category ? .white : .bgBrown)
                                        .padding(.horizontal, 17)
                                        .padding(.vertical, 8)
                                        .background(
                                            Capsule().fill(selectedCategory == category ? Color.bgBrown : Color.white)
                                        )
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.top, 16)
                    .padding(.bottom, 12)

                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            ForEach(filteredRecipes) { recipe in
                                Button {
                                    selectedRecipe = recipe
                                } label: {
                                    recipeCard(recipe)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 4)
                        .padding(.bottom, 16)
                    }
                    .padding(.bottom, 90)
                }
            }
            .navigationDestination(item: $selectedRecipe) { recipe in
                RecipeDetailView(recipe: recipe)
            }
        }
    }

    private func recipeCard(_ recipe: Recipe) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 150)
                .frame(maxWidth: .infinity)
                .clipped()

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
    RecipesView()
        .environment(RecipesViewModel())
}
