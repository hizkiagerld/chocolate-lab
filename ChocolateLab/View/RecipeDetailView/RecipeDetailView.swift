import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    let library: RecipeLibrary

    @State private var showsSaveError = false

    var body: some View {
        List {
            if let imageName = recipe.imageName {
                RecipePhoto(imageName: imageName)
                    .aspectRatio(1.65, contentMode: .fit)
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
            }

            Section("Ingredients") {
                ForEach(recipe.ingredients.indices, id: \.self) { index in
                    let ingredient = recipe.ingredients[index]
                    LabeledContent {
                        Text(ingredient.amount)
                    } label: {
                        Text(ingredient.name)
                    }
                }
            }

            Section("Instructions") {
                ForEach(recipe.instructions.indices, id: \.self) { index in
                    HStack(alignment: .firstTextBaseline, spacing: 12) {
                        Text("\(index + 1).")
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                        Text(recipe.instructions[index])
                    }
                    .padding(.vertical, 4)
                    .accessibilityElement(children: .combine)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color("Background").ignoresSafeArea())
        .navigationTitle(recipe.title)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                if library.isSaved(recipe) {
                    Image(systemName: "bookmark.fill")
                        .foregroundStyle(Color("Saved Bookmark"))
                        .accessibilityLabel("Recipe saved")
                } else {
                    Button("Save Recipe", systemImage: "bookmark") {
                        do {
                            try library.save(recipe)
                        } catch {
                            showsSaveError = true
                        }
                    }
                    .tint(.primary)
                }
            }
        }
        .alert("Couldn’t Save Recipe", isPresented: $showsSaveError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please try again.")
        }
    }
}
