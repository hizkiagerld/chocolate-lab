import Foundation

struct Recipe: Codable, Identifiable {
    struct Ingredient: Codable {
        let name: String
        let amount: String
    }

    let id: String
    let title: String
    let imageName: String?
    let ingredients: [Ingredient]
    let instructions: [String]

    static func loadCatalog(from bundle: Bundle = .main) throws -> [Recipe] {
        guard let url = bundle.url(forResource: "Recipes", withExtension: "json") else {
            throw CocoaError(.fileNoSuchFile, userInfo: [NSFilePathErrorKey: "Recipes.json"])
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([Recipe].self, from: data)
    }
}
