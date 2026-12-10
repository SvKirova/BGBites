import Foundation
import FirebaseFirestore

enum RecipeCategory: String, Codable, CaseIterable {
    case soups = "Soups"
    case salads = "Salads"
    case mainDishes = "Main Dishes"
    case desserts = "Desserts"

    var badgeText: String {
        switch self {
        case .soups: return "SOUP"
        case .salads: return "SALAD"
        case .mainDishes: return "MAIN DISH"
        case .desserts: return "DESSERT"
        }
    }

    var singularName: String {
        switch self {
        case .soups: return "Soup"
        case .salads: return "Salad"
        case .mainDishes: return "Main dish"
        case .desserts: return "Dessert"
        }
    }
}

struct Ingredient: Codable, Hashable {
    var name: String
    var amount: String
}

struct Recipe: Codable, Identifiable, Hashable {
    @DocumentID var id: String?
    var name: String
    var bulgarianName: String
    var category: RecipeCategory
    var prepTime: String
    var difficulty: String
    var servings: Int
    var isRecipeOfTheDay: Bool
    var isPopular: Bool
    var imageName: String
    var audioName: String
    var youtubeUrl: String
    var ingredients: [Ingredient]
    var steps: [String]
    var tip: String

    var stableId: String {
        id ?? imageName
    }
}
