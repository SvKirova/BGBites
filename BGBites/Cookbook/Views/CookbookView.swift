import SwiftUI

struct CookbookView: View {
    var body: some View {
        ZStack {
            Color.bgPink.ignoresSafeArea()
            Text("My cookbook")
                .font(.custom("VampiroOne-Regular", size: 34))
                .foregroundStyle(Color.bgBrown)
        }
    }
}

#Preview {
    CookbookView()
}
