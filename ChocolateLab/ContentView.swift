import SwiftUI

struct ContentView: View {
    @Binding var libraryResult: Result<RecipeLibrary, Error>?

    var body: some View {
        Group {
            switch libraryResult {
            case .success(let library):
                MainContainerView(library: library)
            case .failure:
                ContentUnavailableView {
                    Label("Recipes Unavailable", systemImage: "book.closed")
                } description: {
                    Text("ChocolateLab couldn’t open the local recipe library.")
                } actions: {
                    Button("Try Again", action: loadLibrary)
                        .buttonStyle(.borderedProminent)
                }
            case nil:
                ProgressView("Loading Recipes")
            }
        }
        .tint(Color("Sephia Primary"))
        .task {
            if libraryResult == nil {
                loadLibrary()
            }
        }
    }

    private func loadLibrary() {
        libraryResult = Result { try RecipeLibrary.load() }
    }
}
