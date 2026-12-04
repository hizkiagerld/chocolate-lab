import SwiftUI

struct RecipeRow: View {
    let recipe: Recipe

    var body: some View {
        HStack(spacing: 12) {
            RecipePhoto(imageName: recipe.imageName)
                .frame(width: 56, height: 56)
                .clipShape(.rect(cornerRadius: 10))

            Text(recipe.title)
                .font(.body)
                .foregroundStyle(.primary)
        }
        .padding(.vertical, 4)
    }
}
