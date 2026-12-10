import SwiftUI

struct HomeView: View {
    @Environment(AuthViewModel.self) private var auth
    @Environment(RecipesViewModel.self) private var recipesVM

    var onExploreAll: () -> Void = {}

    private let chips: [(title: String, category: RecipeCategory?)] = [
        ("All", nil),
        ("Soups", .soups),
        ("Salads", .salads),
        ("Main Dishes", .mainDishes),
        ("Desserts", .desserts)
    ]

    @State private var selectedCategory: RecipeCategory? = nil
    @State private var selectedRecipe: Recipe? = nil

    private var displayedPopular: [Recipe] {
        guard let selectedCategory else {
            return recipesVM.popularRecipes
        }
        return recipesVM.recipes.filter { $0.category == selectedCategory }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color.bgPink.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(auth.displayName.isEmpty ? "Good morning" : "Good morning, \(auth.displayName)")
                                    .font(.custom("Poppins-Regular", size: 15))
                                Text("Let's cook!")
                                    .font(.custom("VampiroOne-Regular", size: 34))
                            }
                            .foregroundColor(.bgBrown)

                            Spacer()

                            Image("logo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .background(Circle().fill(.white))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)

                        if let featured = recipesVM.recipeOfTheDay {
                            Text("Recipe of the day")
                                .font(.custom("Poppins-Medium", size: 20))
                                .foregroundColor(.bgBrown)
                                .padding(.horizontal, 20)
                                .padding(.top, 10)
                                .padding(.bottom, 10)

                            Button {
                                selectedRecipe = featured
                            } label: {
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 24)
                                        .fill(Color.bgBlush)

                                    HStack {
                                        Spacer()
                                        Image(featured.imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 190, height: 196)
                                            .clipped()
                                    }

                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(featured.category.badgeText)
                                            .font(.custom("Poppins-SemiBold", size: 12))
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 5)
                                            .background(Capsule().fill(Color.bgBrown))

                                        Text(featured.name)
                                            .font(.custom("Poppins-SemiBold", size: 20))

                                        HStack(spacing: 6) {
                                            Image(systemName: "clock")
                                            Text("\(featured.prepTime)  ·  \(featured.difficulty)")
                                        }
                                        .font(.custom("Poppins-Regular", size: 14))
                                    }
                                    .foregroundColor(.bgBrown)
                                    .padding(.leading, 20)
                                    .padding(.top, 50)
                                }
                                .frame(height: 196)
                                .clipShape(RoundedRectangle(cornerRadius: 24))
                                .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
                                .padding(.horizontal, 20)
                            }
                            .buttonStyle(.plain)
                        }

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(chips, id: \.title) { chip in
                                    let isSelected = chip.category == selectedCategory
                                    Button {
                                        selectedCategory = chip.category
                                    } label: {
                                        Text(chip.title)
                                            .font(.custom(isSelected ? "Poppins-SemiBold" : "Poppins-Regular", size: 16))
                                            .foregroundColor(isSelected ? .white : .bgBrown)
                                            .padding(.horizontal, 17)
                                            .padding(.vertical, 8)
                                            .background(
                                                Capsule().fill(isSelected ? Color.bgBrown : Color.white)
                                            )
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        .padding(.top, 36)

                        HStack {
                            Text("Popular recipes")
                                .font(.custom("Poppins-SemiBold", size: 20))
                            Spacer()
                            Button("Explore all") { onExploreAll() }
                                .font(.custom("Poppins-SemiBold", size: 15))
                        }
                        .foregroundColor(.bgBrown)
                        .padding(.horizontal, 20)
                        .padding(.top, 28)
                        .padding(.bottom, 16)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 20) {
                                ForEach(displayedPopular) { recipe in
                                    Button {
                                        selectedRecipe = recipe
                                    } label: {
                                        VStack(spacing: 0) {
                                            ZStack {
                                                Image("card-bg")
                                                    .resizable()
                                                    .scaledToFill()

                                                Image(recipe.imageName)
                                                    .resizable()
                                                    .scaledToFill()
                                            }
                                            .frame(width: 160, height: 156)
                                            .clipped()

                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(recipe.name)
                                                    .font(.custom("Poppins-Medium", size: 15))
                                                    .lineLimit(1)
                                                Text("\(recipe.category.singularName) · \(recipe.prepTime)")
                                                    .font(.custom("Poppins-Regular", size: 13))
                                                    .foregroundColor(.bgBrown.opacity(0.8))
                                                    .lineLimit(1)
                                            }
                                            .foregroundColor(.bgBrown)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding(10)
                                            .background(Color.white)
                                        }
                                        .frame(width: 160)
                                        .clipShape(RoundedRectangle(cornerRadius: 16))
                                        .shadow(color: .black.opacity(0.12), radius: 6, y: 4)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 16)
                        }
                    }
                    .padding(.bottom, 120)
                }
            }
            .navigationDestination(item: $selectedRecipe) { recipe in
                RecipeDetailView(recipe: recipe)
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(AuthViewModel())
        .environment(RecipesViewModel())
}
