import SwiftUI

struct HomeView: View {
    let library: RecipeLibrary

    @State private var searchText = ""
    @State private var showsEditor = false

    private var query: String {
        searchText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var searchResults: [Recipe] {
        (library.catalog + library.customRecipes).filter { recipe in
            recipe.title.localizedStandardContains(query)
                || recipe.ingredients.contains { $0.name.localizedStandardContains(query) }
        }
    }

    var body: some View {
        List {
            if query.isEmpty {
                if let featured = library.catalog.first {
                    Section("Featured") {
                        NavigationLink {
                            RecipeDetailView(recipe: featured, library: library)
                        } label: {
                            VStack(alignment: .leading, spacing: 10) {
                                RecipePhoto(imageName: featured.imageName)
                                    .aspectRatio(2, contentMode: .fit)
                                    .clipShape(.rect(cornerRadius: 12))
                                Text(featured.title)
                                    .font(.headline)
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }

                if !library.customRecipes.isEmpty {
                    Section("My Recipes") {
                        recipeLinks(library.customRecipes)
                    }
                }

                if library.catalog.count > 1 {
                    Section("More Recipes") {
                        recipeLinks(Array(library.catalog.dropFirst()))
                    }
                }
            } else {
                recipeLinks(searchResults)
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color("Background").ignoresSafeArea())
        .overlay {
            if !query.isEmpty && searchResults.isEmpty {
                ContentUnavailableView.search(text: query)
            }
        }
        .navigationTitle("Recipes")
        .searchable(text: $searchText, prompt: "Search recipes or ingredients")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("New Recipe", systemImage: "plus") {
                    showsEditor = true
                }
            }
        }
        .sheet(isPresented: $showsEditor) {
            AddCustomView(library: library)
        }
    }

    private func recipeLinks(_ recipes: [Recipe]) -> some View {
        ForEach(recipes) { recipe in
            NavigationLink {
                RecipeDetailView(recipe: recipe, library: library)
            } label: {
                RecipeRow(recipe: recipe)
            }
        }
    }
}
