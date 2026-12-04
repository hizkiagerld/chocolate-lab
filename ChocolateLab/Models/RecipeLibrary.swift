import Foundation
import Observation

@Observable
final class RecipeLibrary {
    private struct UserData: Codable {
        var savedIDs: [Recipe.ID] = []
        var customRecipes: [Recipe] = []
    }

    let catalog: [Recipe]
    private let fileURL: URL
    private var userData: UserData

    var customRecipes: [Recipe] {
        userData.customRecipes
    }

    var savedRecipes: [Recipe] {
        let recipes = catalog + customRecipes
        return userData.savedIDs.compactMap { id in
            recipes.first { $0.id == id }
        }
    }

    static func load() throws -> RecipeLibrary {
        let folder = try FileManager.default.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        ).appending(path: "ChocolateLab", directoryHint: .isDirectory)

        return try RecipeLibrary(
            catalog: Recipe.loadCatalog(),
            fileURL: folder.appending(path: "Library.json")
        )
    }

    init(catalog: [Recipe], fileURL: URL) throws {
        self.catalog = catalog
        self.fileURL = fileURL

        do {
            let data = try Data(contentsOf: fileURL)
            userData = try JSONDecoder().decode(UserData.self, from: data)
        } catch let error as CocoaError where error.code == .fileReadNoSuchFile {
            userData = UserData()
        }
    }

    func isSaved(_ recipe: Recipe) -> Bool {
        userData.savedIDs.contains(recipe.id)
    }

    func save(_ recipe: Recipe) throws {
        guard !isSaved(recipe) else { return }
        var updatedData = userData
        updatedData.savedIDs.insert(recipe.id, at: 0)
        try persist(updatedData)
    }

    func removeFromSaved(_ recipe: Recipe) throws {
        guard isSaved(recipe) else { return }
        var updatedData = userData
        updatedData.savedIDs.removeAll { $0 == recipe.id }
        try persist(updatedData)
    }

    func addRecipe(title: String, ingredients: [Recipe.Ingredient], instructions: [String]) throws {
        let recipe = Recipe(
            id: UUID().uuidString,
            title: title,
            imageName: nil,
            ingredients: ingredients,
            instructions: instructions
        )
        var updatedData = userData
        updatedData.customRecipes.insert(recipe, at: 0)
        try persist(updatedData)
    }

    private func persist(_ updatedData: UserData) throws {
        let data = try JSONEncoder().encode(updatedData)
        try FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )
        try data.write(to: fileURL, options: .atomic)
        userData = updatedData
    }
}
