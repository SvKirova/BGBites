import SwiftUI

struct RecipesView: View {

    private let recipes = [
        Recipe(name: "Tarator", category: .soups, time: "15 min", difficulty: "Easy", image: "banitsa"),
        Recipe(name: "Stuffed peppers", category: .mainDishes, time: "1 h 10 min", difficulty: "Medium", image: "banitsa"),
        Recipe(name: "Banitsa", category: .desserts, time: "1 h 15 min", difficulty: "Easy", image: "banitsa"),
        Recipe(name: "Snezhanka salad", category: .salads, time: "10 min", difficulty: "Easy", image: "banitsa"),
        Recipe(name: "Potato salad", category: .salads, time: "40 min", difficulty: "Easy", image: "banitsa")
    ]

    private let chips: [(title: String, category: RecipeCategory?)] = [
        ("All", nil),
        ("Soups", .soups),
        ("Salads", .salads),
        ("Main Dishes", .mainDishes),
        ("Desserts", .desserts)
    ]

    @State private var selectedCategory: RecipeCategory? = nil

    private var filteredRecipes: [Recipe] {
        guard let selectedCategory else { return recipes }
        return recipes.filter { $0.category == selectedCategory }
    }

    private func tagText(for category: RecipeCategory) -> String {
        switch category {
        case .soups: return "SOUP"
        case .salads: return "SALAD"
        case .mainDishes: return "MAIN DISH"
        case .desserts: return "DESSERT"
        }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.bgPink.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                Text("Recipes")
                    .font(.custom("VampiroOne-Regular", size: 34))
                    .foregroundColor(.bgBrown)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                categoryChips
                    .padding(.top, 16)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        ForEach(filteredRecipes, id: \.name) { recipe in
                            recipeCard(recipe)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 120)
                }
            }
        }
    }

    private var categoryChips: some View {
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
                            .background(Capsule().fill(isSelected ? Color.bgBrown : Color.white))
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private func recipeCard(_ recipe: Recipe) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Color.clear
                .frame(height: 150)
                .overlay(
                    Image(recipe.image)
                        .resizable()
                        .scaledToFill()
                )
                .clipped()

            VStack(alignment: .leading, spacing: 6) {
                Text(tagText(for: recipe.category))
                    .font(.custom("Poppins-SemiBold", size: 11))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Capsule().fill(Color.bgBrown))

                Text(recipe.name)
                    .font(.custom("Poppins-SemiBold", size: 18))

                HStack(spacing: 6) {
                    Image(systemName: "clock")
                    Text("\(recipe.time)  ·  \(recipe.difficulty)")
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
}
