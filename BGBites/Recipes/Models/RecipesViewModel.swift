import Foundation
import Observation
import FirebaseAuth
import FirebaseFirestore

@Observable
final class RecipesViewModel {
    var recipes: [Recipe] = []
    var savedRecipeIds: Set<String> = []
    var isLoading = false

    private let db = Firestore.firestore()

    var recipeOfTheDay: Recipe? {
        recipes.first(where: { $0.isRecipeOfTheDay }) ?? recipes.first
    }

    var popularRecipes: [Recipe] {
        let popular = recipes.filter { $0.isPopular }
        return popular.isEmpty ? Array(recipes.prefix(5)) : popular
    }

    var savedRecipes: [Recipe] {
        recipes.filter { savedRecipeIds.contains($0.stableId) }
    }

    func fetchAllData() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let snapshot = try await db.collection("recipes").getDocuments()
            self.recipes = snapshot.documents.compactMap { try? $0.data(as: Recipe.self) }
        } catch {
            print("Error fetching recipes: \(error)")
        }

        await fetchSavedIds()
    }

    func fetchSavedIds() async {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        do {
            let doc = try await db.collection("users").document(uid).getDocument()
            if let ids = doc.data()?["savedRecipeIds"] as? [String] {
                self.savedRecipeIds = Set(ids)
            }
        } catch {
            print("Error fetching saved recipes: \(error)")
        }
    }

    func isSaved(_ recipe: Recipe) -> Bool {
        savedRecipeIds.contains(recipe.stableId)
    }

    func toggleSaved(_ recipe: Recipe) {
        let targetId = recipe.stableId
        let currentlySaved = savedRecipeIds.contains(targetId)

        if currentlySaved {
            savedRecipeIds.remove(targetId)
        } else {
            savedRecipeIds.insert(targetId)
        }

        guard let uid = Auth.auth().currentUser?.uid else { return }
        let userRef = db.collection("users").document(uid)

        if currentlySaved {
            userRef.setData(["savedRecipeIds": FieldValue.arrayRemove([targetId])], merge: true)
        } else {
            userRef.setData(["savedRecipeIds": FieldValue.arrayUnion([targetId])], merge: true)
        }
    }
}
