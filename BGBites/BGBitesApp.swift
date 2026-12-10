import SwiftUI
import FirebaseCore
import FirebaseAuth

@main
struct BGBitesApp: App {
    @State private var auth: AuthViewModel
    @State private var recipesVM: RecipesViewModel

    init() {
        FirebaseApp.configure()
        _auth = State(initialValue: AuthViewModel())
        _recipesVM = State(initialValue: RecipesViewModel())
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if auth.user != nil {
                    MainTabView()
                } else {
                    WelcomeView()
                }
            }
            .environment(auth)
            .environment(recipesVM)
            .task(id: auth.user?.uid) {
                if auth.user != nil {
                    await recipesVM.fetchAllData()
                }
            }
        }
    }
}
