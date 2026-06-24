//
//  NewArrivalView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 20/06/26.
//

import SwiftUI

struct LatestRecipesView: View {
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Latest Recipes")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
                
            
            ScrollView{
                LazyVGrid(columns: columns, spacing: 10){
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




struct LatestRecipesCard: View {
    var imageName: String
    var title: String
    
    var body: some View {
        VStack(alignment: .leading) {

            Image(imageName).resizable().scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 140)
                .clipped()
                .cornerRadius(15)
            
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(Color(.black))
                .fontWeight(.bold)
                .padding(.top, 4)
                .lineLimit(2)
                .minimumScaleFactor(0.5)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .top)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    LatestRecipesView()
}
