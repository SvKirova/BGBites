import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.bgPink.ignoresSafeArea()

            Group {
                switch selectedTab {
                case 0:
                    HomeView(onExploreAll: { selectedTab = 1 })
                case 1:
                    RecipesView()
                case 2:
                    CookbookView()
                default:
                    ProfileView()
                }
            }

            TabBar(selectedTab: $selectedTab)
        }
    }
}

#Preview {
    MainTabView()
        .environment(AuthViewModel())
}
