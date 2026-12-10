import SwiftUI

struct LoginView: View {
    @Environment(AuthViewModel.self) private var auth

    @State private var email = ""
    @State private var password = ""

    private var isFormValid: Bool {
        !email.trimmingCharacters(in: .whitespaces).isEmpty && !password.isEmpty
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AuthHeader(
                    title: "Welcome back!",
                    subtitle: "Log in to discover your favorite recipes."
                )

                VStack(spacing: 20) {
                    AppTextField(
                        title: "Email",
                        placeholder: "Enter your email",
                        text: $email,
                        keyboard: .emailAddress
                    )
                    AppTextField(
                        title: "Password",
                        placeholder: "Enter your password",
                        text: $password,
                        isSecure: true
                    )
                }
                .padding(.top, 16)

                if auth.errorMessage != nil {
                    Text("Email or password is incorrect. Please try again.")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }
                Button(auth.isLoading ? "Logging in..." : "Log In") {
                    Task {
                        await auth.signIn(
                            email: email.trimmingCharacters(in: .whitespaces),
                            password: password
                        )
                    }
                }
                .buttonStyle(
                    PrimaryButtonStyle(
                        backgroundColor: .bgBrown,
                        textColor: .white
                    )
                )
                .disabled(!isFormValid || auth.isLoading)
                .padding(.top, 24)

                HStack(spacing: 4) {
                    Text("Don't have an account?")
                    NavigationLink {
                        RegisterView()
                    } label: {
                        Text("Sign Up")
                            .font(.custom("Poppins-Bold", size: 15))
                    }
                }
                .font(.custom("Poppins-Regular", size: 15))
                .foregroundStyle(.bgBrown)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
        .scrollBounceBehavior(.basedOnSize)
        .background(Color.bgPink.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            auth.errorMessage = nil
        }
    }
}

#Preview {
    NavigationStack {
        LoginView()
    }
    .environment(AuthViewModel())
}
