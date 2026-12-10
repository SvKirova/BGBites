import SwiftUI
import FirebaseAuth

struct ProfileView: View {
    @Environment(AuthViewModel.self) private var auth

    private var initials: String {
        auth.displayName.first.map { String($0).uppercased() } ?? "?"
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgPink.ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack(spacing: 16) {
                        Text(initials)
                            .font(.custom("VampiroOne-Regular", size: 34))
                            .foregroundStyle(.white)
                            .frame(width: 80, height: 80)
                            .background(Circle().fill(Color.bgBrown))

                        VStack(alignment: .leading, spacing: 4) {
                            Text(auth.displayName.isEmpty ? "Your name" : auth.displayName)
                                .font(.custom("VampiroOne-Regular", size: 28))
                            Text(auth.user?.email ?? "")
                                .font(.custom("Poppins-Regular", size: 14))
                        }
                        .foregroundStyle(Color.bgBrown)

                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    VStack(spacing: 16) {
                        NavigationLink {
                            AboutView()
                        } label: {
                            Text("About BG Bites")
                        }
                        .buttonStyle(
                            PrimaryButtonStyle(
                                backgroundColor: .white,
                                textColor: .bgBrown,
                                borderColor: .bgBrown
                            )
                        )

                        Button("Log out") {
                            auth.signOut()
                        }
                        .buttonStyle(
                            PrimaryButtonStyle(
                                backgroundColor: .white,
                                textColor: .bgBrown,
                                borderColor: .bgBrown
                            )
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 32)

                    Spacer()
                }
            }
        }
        .tint(.bgBrown)
    }
}

#Preview {
    ProfileView()
        .environment(AuthViewModel())
}
