import SwiftUI

struct RecipePhoto: View {
    let imageName: String?

    var body: some View {
        Rectangle()
            .fill(.quaternary)
            .overlay {
                if let imageName {
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: "book.closed")
                        .foregroundStyle(.secondary)
                }
            }
            .clipped()
            .accessibilityHidden(true)
    }
}
