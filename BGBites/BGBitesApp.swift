import SwiftUI
import FirebaseCore

@main
struct BGBitesApp: App {
    @State private var auth: AuthViewModel

    init() {
        FirebaseApp.configure()
        _auth = State(initialValue: AuthViewModel())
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
        }
    }
}
