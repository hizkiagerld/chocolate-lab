import SwiftUI

struct FavoritesView: View {
    let library: RecipeLibrary
    @State private var showsRemoveError = false

    var body: some View {
        Group {
            if library.savedRecipes.isEmpty {
                ContentUnavailableView(
                    "No Saved Recipes",
                    systemImage: "bookmark",
                    description: Text("Tap the bookmark on a recipe to find it here later.")
                )
            } else {
                List(library.savedRecipes) { recipe in
                    NavigationLink {
                        RecipeDetailView(recipe: recipe, library: library)
                    } label: {
                        RecipeRow(recipe: recipe)
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            removeFromSaved(recipe)
                        } label: {
                            Label("Remove from Saved", systemImage: "trash")
                        }
                    }
                    .accessibilityAction(named: Text("Remove from Saved")) {
                        removeFromSaved(recipe)
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("Background").ignoresSafeArea())
        .navigationTitle("Saved Recipes")
        .alert("Couldn’t Remove Recipe", isPresented: $showsRemoveError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("The recipe is still saved. Please try again.")
        }
    }

    private func removeFromSaved(_ recipe: Recipe) {
        do {
            try withAnimation {
                try library.removeFromSaved(recipe)
            }
        } catch {
            showsRemoveError = true
        }
    }
}
