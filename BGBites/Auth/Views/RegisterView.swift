import SwiftUI

struct RegisterView: View {
    @Environment(AuthViewModel.self) private var auth

    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    private var isFormValid: Bool {
        !fullName.trimmingCharacters(in: .whitespaces).isEmpty
        && email.contains("@")
        && password.count >= 6
        && password == confirmPassword
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AuthHeader(
                    title: "Create account",
                    subtitle: "Join us and explore Bulgarian cuisine."
                )

                VStack(spacing: 20) {
                    AppTextField(
                        title: "Full Name",
                        placeholder: "Enter your name",
                        text: $fullName
                    )
                    AppTextField(
                        title: "Email",
                        placeholder: "Enter your email",
                        text: $email,
                        keyboard: .emailAddress
                    )
                    AppTextField(
                        title: "Password",
                        placeholder: "Create a password (min. 6 characters)",
                        text: $password,
                        isSecure: true
                    )
                    AppTextField(
                        title: "Confirm Password",
                        placeholder: "Repeat your password",
                        text: $confirmPassword,
                        isSecure: true
                    )
                }
                .padding(.top, 16)

                if auth.errorMessage != nil {
                    Text("Could not create account. Please check your details and try again.")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }

                Button(auth.isLoading ? "Creating..." : "Create Account") {
                    Task {
                        await auth.register(
                            name: fullName.trimmingCharacters(in: .whitespaces),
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
                    Text("Already have an account?")
                    NavigationLink {
                        LoginView()
                    } label: {
                        Text("Log In")
                            .font(.custom("Poppins-Bold", size: 15, relativeTo: .subheadline))
                            .bold()
                    }
                }
                .font(.custom("Poppins-Regular", size: 15, relativeTo: .subheadline))
                .foregroundStyle(.bgBrown)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
        .scrollBounceBehavior(.basedOnSize)
        .background(Color.bgPink.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { auth.errorMessage = nil }
    }
}

#Preview {
    NavigationStack {
        RegisterView()
    }
    .environment(AuthViewModel())
}
