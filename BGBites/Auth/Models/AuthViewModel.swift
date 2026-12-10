import SwiftUI
import FirebaseCore
import FirebaseAuth

@Observable
class AuthViewModel {
    var user: User?
    var errorMessage: String?
    var isLoading = false

    var displayName: String {
        user?.displayName ?? ""
    }

    init() {
        guard FirebaseApp.app() != nil else { return }

        _ = Auth.auth().addStateDidChangeListener { _, user in
            self.user = user
        }
    }

    func register(name: String, email: String, password: String) async {
        isLoading = true
        errorMessage = nil

        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            let changeRequest = result.user.createProfileChangeRequest()
            changeRequest.displayName = name
            try await changeRequest.commitChanges()
            self.user = Auth.auth().currentUser
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func signIn(email: String, password: String) async {
        isLoading = true
        errorMessage = nil

        do {
            try await Auth.auth().signIn(withEmail: email, password: password)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func signOut() {
        try? Auth.auth().signOut()
    }
}
