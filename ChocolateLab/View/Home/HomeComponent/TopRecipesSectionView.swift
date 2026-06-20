//
//  TopRecipesSectionView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct TopRecipesSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Top Recipes")
                .font(.system(size: 28))
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
            
            ScrollView(.horizontal, showsIndicators: false){
            HStack(spacing: 15) {
                
                    NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Ice Cream")) {
                        TopRecipeCard(imageName: "IceCream", title: "Chocolate Ice Cream")}
                    
                    NavigationLink(destination: RecipeDetailView(recipeName: "Cookies")) {
                        TopRecipeCard(imageName: "Cookies", title: "Cookies")
                    }
                    NavigationLink(destination: RecipeDetailView(recipeName: "Creme Egg Chocolate")) {
                        TopRecipeCard(imageName: "CremeEgg", title: "Creme Eggs Chocolate")
                    }
                    
                NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Cheesecake")) {
                    TopRecipeCard(imageName: "ChocolateCheese", title: "Chocolate Cheesecake")
                }
                    
                }
            }
        }
    }
}

#Preview {
    TopRecipesSectionView()
}
