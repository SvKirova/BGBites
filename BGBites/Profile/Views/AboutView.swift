import SwiftUI

struct AboutView: View {
    var body: some View {
        ZStack {
            Color.bgPink.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    AuthHeader(
                        title: "BG Bites",
                        subtitle: "BULGARIAN RECIPES"
                    )

                    VStack(alignment: .leading, spacing: 16) {
                        Text("About the app")
                            .font(.custom("VampiroOne-Regular", size: 24))

                        Text("BG Bites is an app created to help you discover and enjoy traditional Bulgarian cuisine. It brings together a variety of Bulgarian recipes, from popular dishes like banitsa and shopska salad to homemade meals and delicious desserts.")

                        Text("The app makes it easy to explore recipes by category, search for dishes and find inspiration for your next meal. You can also save your favorite recipes so you can quickly find them whenever you want to cook again.")

                        Text("Our goal is to make Bulgarian cooking simple and enjoyable while helping people discover traditional flavors and keep Bulgarian food traditions alive.")
                    }
                    .font(.custom("Poppins-Regular", size: 14))
                    .foregroundStyle(Color.bgBrown)
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Text("© 2026 BG Bites. All rights reserved.")
                        .font(.custom("Poppins-Regular", size: 12))
                        .foregroundStyle(Color.bgBrown.opacity(0.7))
                        .padding(.top, 16)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
