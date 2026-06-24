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
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
            
            LazyVGrid(columns: columns, spacing: 15) {
                NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Cake", imageName: "Choco1")) {
                    TrendingCard(imageName: "Choco1", title: "Chocolate Cake")
                }
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Brownies", imageName: "Brownies")) {
                    TrendingCard(imageName: "Brownies", title: "Brownies")
                }
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Pudding", imageName: "Pudding")) {
                    TrendingCard(imageName: "Pudding", title: "Pudding")
                }
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Cookies", imageName: "Cookies")) {
                    TrendingCard(imageName: "Cookies", title: "Cookies")
                }
            }
        }
    }
}

#Preview {
    TrendingSectionView()
}
