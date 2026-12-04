//  ChocolateLabApp.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 17/06/26.
//

import SwiftUI

@main
struct ChocolateLabApp: App {
    @State private var libraryResult: Result<RecipeLibrary, Error>?

    var body: some Scene {
        WindowGroup {
            ContentView(libraryResult: $libraryResult)
        }
    }
}
