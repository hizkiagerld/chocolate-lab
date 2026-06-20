//
//  TrendingSectionView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct TrendingSectionView: View {
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Trending")
                .font(.system(size: 28))
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
            
            LazyVGrid(columns: columns, spacing: 15) {
                NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Cake")) {
                    TrendingCard(imageName: "Choco1", title: "Chocolate Cake")
                }
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Brownies")) {
                    TrendingCard(imageName: "Brownies", title: "Brownies")
                }
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Pudding")) {
                    TrendingCard(imageName: "Pudding", title: "Pudding")
                }
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Cookies")) {
                    TrendingCard(imageName: "Cookies", title: "Cookies")
                }
            }
        }
    }
}

#Preview {
    TrendingSectionView()
}
