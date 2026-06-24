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
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
            
            ScrollView(.horizontal, showsIndicators: false){
            HStack(spacing: 15) {
                
                NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Ice Cream", imageName: "IceCream")) {
                        TopRecipeCard(imageName: "IceCream", title: "Chocolate Ice Cream")}
                    
                NavigationLink(destination: RecipeDetailView(recipeName: "Cookies", imageName: "Cookies")) {
                        TopRecipeCard(imageName: "Cookies", title: "Cookies")
                    }
                NavigationLink(destination: RecipeDetailView(recipeName: "Creme Egg Chocolate", imageName: "CremeEgg")) {
                        TopRecipeCard(imageName: "CremeEgg", title: "Creme Eggs Chocolate")
                    }
                    
                NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Cheesecake", imageName: "ChocolateCheese")) {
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
