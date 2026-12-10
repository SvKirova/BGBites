import SwiftUI

struct RecipeDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(RecipesViewModel.self) private var recipesVM

    let recipe: Recipe
    @State private var completedSteps: Set<Int> = []

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {

                ZStack {
                    Image(recipe.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 270)
                        .frame(maxWidth: .infinity)
                        .clipped()

                    if let url = URL(string: recipe.youtubeUrl) {
                        Link(destination: url) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.bgBrown)
                                .frame(width: 60, height: 60)
                                .background(Circle().fill(Color.white.opacity(0.9)))
                                .shadow(radius: 6)
                        }
                    }

                    VStack {
                        HStack {
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "arrow.left")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.bgBrown)
                                    .padding(11)
                                    .background(Circle().fill(Color.white.opacity(0.9)))
                            }

                            Spacer()

                            Button {
                                recipesVM.toggleSaved(recipe)
                            } label: {
                                Image(systemName: recipesVM.isSaved(recipe) ? "bookmark.fill" : "bookmark")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.bgBrown)
                                    .padding(11)
                                    .background(Circle().fill(Color.white.opacity(0.9)))
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 54)

                        Spacer()
                    }
                }
                .frame(height: 270)

                VStack(alignment: .leading, spacing: 20) {
                    Text(recipe.category.badgeText)
                        .font(.custom("Poppins-SemiBold", size: 11))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(Color.bgBrown))

                    HStack(spacing: 10) {
                        Text(recipe.name)
                            .font(.custom("VampiroOne-Regular", size: 30))
                            .foregroundColor(.bgBrown)

                        Button {
                            AudioPlayerManager.shared.playAudio(named: recipe.audioName)
                        } label: {
                            Image(systemName: "speaker.wave.2.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.bgBrown)
                                .padding(6)
                        }
                    }

                    HStack(spacing: 12) {
                        infoBox(icon: "clock", text: recipe.prepTime)
                        infoBox(icon: "flame", text: recipe.difficulty)
                        infoBox(icon: "person.2", text: "\(recipe.servings) serves")
                    }

                    Divider()

                    Text("Ingredients")
                        .font(.custom("VampiroOne-Regular", size: 22))
                        .foregroundColor(.bgBrown)

                    VStack(spacing: 12) {
                        ForEach(recipe.ingredients, id: \.self) { item in
                            HStack {
                                Text(item.name)
                                    .font(.custom("Poppins-Regular", size: 15))
                                Spacer()
                                Text(item.amount)
                                    .font(.custom("Poppins-SemiBold", size: 15))
                            }
                            .foregroundColor(.bgBrown)
                        }
                    }

                    Divider()
                    
                    Text("Steps")
                        .font(.custom("VampiroOne-Regular", size: 22))
                        .foregroundColor(.bgBrown)

                    VStack(alignment: .leading, spacing: 14) {
                        ForEach(Array(recipe.steps.enumerated()), id: \.offset) { index, step in
                            let isDone = completedSteps.contains(index)
                            Button {
                                if isDone {
                                    completedSteps.remove(index)
                                } else {
                                    completedSteps.insert(index)
                                }
                            } label: {
                                HStack(alignment: .top, spacing: 12) {
                                    Image(systemName: isDone ? "checkmark.square.fill" : "square")
                                        .font(.system(size: 20))
                                        .foregroundColor(.bgBrown)
                                        .padding(.top, 2)

                                    Text(step)
                                        .font(.custom("Poppins-Regular", size: 14))
                                        .foregroundColor(isDone ? .bgBrown.opacity(0.55) : .bgBrown)
                                        .strikethrough(isDone)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    if !recipe.tip.isEmpty {
                        Text("Tip: \(recipe.tip)")
                            .font(.custom("Poppins-SemiBold", size: 14))
                            .foregroundColor(.bgBrown)
                            .padding(.top, 6)
                    }
                }
                .padding(22)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .offset(y: -24)
            }
            .padding(.bottom, 100)
        }
        .background(Color.white.ignoresSafeArea())
        .ignoresSafeArea(edges: .top)
        .navigationBarBackButtonHidden(true)
    }

    private func infoBox(icon: String, text: String) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 20))
            Text(text)
                .font(.custom("Poppins-Medium", size: 13))
        }
        .foregroundColor(.bgBrown)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.bgPink.opacity(0.5))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.bgBrown.opacity(0.35), lineWidth: 1)
                )
        )
    }
}
