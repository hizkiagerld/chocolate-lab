import SwiftUI

struct AddCustomView: View {
    private struct IngredientDraft: Identifiable {
        let id = UUID()
        var name = ""
        var amount = ""
    }

    private struct InstructionDraft: Identifiable {
        let id = UUID()
        var text = ""
    }

    let library: RecipeLibrary

    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var ingredients = [IngredientDraft()]
    @State private var instructions = [InstructionDraft()]
    @State private var showsSaveError = false
    @State private var showsDiscardConfirmation = false

    private var hasChanges: Bool {
        !title.isEmpty || ingredients.contains { !$0.name.isEmpty || !$0.amount.isEmpty }
            || instructions.contains { !$0.text.isEmpty }
    }

    private var cleanedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var cleanedIngredients: [Recipe.Ingredient] {
        ingredients.map {
            Recipe.Ingredient(
                name: $0.name.trimmingCharacters(in: .whitespacesAndNewlines),
                amount: $0.amount.trimmingCharacters(in: .whitespacesAndNewlines)
            )
        }
    }

    private var cleanedInstructions: [String] {
        instructions.map { $0.text.trimmingCharacters(in: .whitespacesAndNewlines) }
    }

    private var canSave: Bool {
        !cleanedTitle.isEmpty
            && !cleanedIngredients.isEmpty
            && cleanedIngredients.allSatisfy { !$0.name.isEmpty && !$0.amount.isEmpty }
            && !cleanedInstructions.isEmpty
            && cleanedInstructions.allSatisfy { !$0.isEmpty }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Recipe") {
                    TextField("Recipe name", text: $title)
                }

                Section {
                    ForEach($ingredients) { $ingredient in
                        VStack(alignment: .leading, spacing: 8) {
                            TextField("Ingredient", text: $ingredient.name)
                            TextField("Amount", text: $ingredient.amount)
                        }
                        .padding(.vertical, 4)
                    }
                    .onDelete { ingredients.remove(atOffsets: $0) }

                    Button("Add Ingredient", systemImage: "plus") {
                        ingredients.append(IngredientDraft())
                    }
                } header: {
                    Text("Ingredients")
                }

                Section {
                    ForEach($instructions) { $instruction in
                        TextField("Describe the step", text: $instruction.text, axis: .vertical)
                            .lineLimit(2...6)
                    }
                    .onDelete { instructions.remove(atOffsets: $0) }

                    Button("Add Step", systemImage: "plus") {
                        instructions.append(InstructionDraft())
                    }
                } header: {
                    Text("Instructions")
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color("Background").ignoresSafeArea())
            .navigationTitle("New Recipe")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        if hasChanges {
                            showsDiscardConfirmation = true
                        } else {
                            dismiss()
                        }
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: saveRecipe)
                        .disabled(!canSave)
                }
            }
            .confirmationDialog("Discard this recipe?", isPresented: $showsDiscardConfirmation, titleVisibility: .visible) {
                Button("Discard Draft", role: .destructive) { dismiss() }
                Button("Keep Editing", role: .cancel) {}
            }
            .alert("Couldn’t Save Recipe", isPresented: $showsSaveError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Your draft is still open. Please try again.")
            }
        }
        .interactiveDismissDisabled(hasChanges)
    }

    private func saveRecipe() {
        do {
            try library.addRecipe(title: cleanedTitle, ingredients: cleanedIngredients, instructions: cleanedInstructions)
            dismiss()
        } catch {
            showsSaveError = true
        }
    }
}
