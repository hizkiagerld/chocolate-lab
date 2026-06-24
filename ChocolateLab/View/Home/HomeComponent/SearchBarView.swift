//
//  SearchBarView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct SearchBarView: View {
    @State private var searchText = ""
    
    var body: some View {
        HStack {
            
            Image(systemName: "magnifyingglass")
                .foregroundColor(.black)
            
            TextField(
                            "Search Recipes",
                            text: $searchText,
                            prompt: Text("Search Recipes").foregroundColor(.black.opacity(0.6))
                        )
            .foregroundColor(Color(.black))
            .keyboardType(.default)
            .submitLabel(.search)
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 15)) 
        .cornerRadius(15)
    }
}

#Preview {
    SearchBarView()
}
