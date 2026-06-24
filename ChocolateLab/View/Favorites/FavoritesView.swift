//
//  FavoritesView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 19/06/26.
//

import SwiftUI

struct FavoritesView: View {
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color("Background").ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 0) {
                    
                    
                    Text("Saved Recipes")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color("Sephia Primary"))
                        .lineLimit(1)
                        .minimumScaleFactor(0.3)
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 20)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 24) {
                            
                            NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Ice Cream", imageName: "IceCream")) {
                                FavoriteLargeCard(imageName: "IceCream", title: "Chocolate Ice Cream")
                            }
                            .buttonStyle(.plain)
                            
                            
                            NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Cookies", imageName: "Cookies")) {
                                FavoriteLargeCard(imageName: "Cookies", title: "Chocolate Cookies")
                            }
                            
                            NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Pudding", imageName: "Pudding")) {
                                FavoriteLargeCard(imageName: "Pudding", title: "Chocolate Pudding")
                            }
                            
                            NavigationLink(destination: RecipeDetailView(recipeName: "Chocolate Cheesecake", imageName: "ChocolateCheese")) {
                                FavoriteLargeCard(imageName: "ChocolateCheese", title: "Chocolate Cheesecake")
                            }
                            
                            .buttonStyle(.plain)
                            
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 110)
                    }
                }
            }
        }
    }
}

#Preview {
    FavoritesView()
}
