import SwiftUI

struct MainContainerView: View {
    let library: RecipeLibrary

    var body: some View {
        TabView {
            Tab("Recipes", systemImage: "book") {
                NavigationStack {
                    HomeView(library: library)
                }
            }

            Tab("Saved", systemImage: "bookmark") {
                NavigationStack {
                    FavoritesView(library: library)
                }
            }
        }
    }
}
