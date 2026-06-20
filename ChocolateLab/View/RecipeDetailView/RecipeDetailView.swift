//
//  RecipeDetailView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct RecipeDetailView: View {
    var recipeName: String
        
        var body: some View {
            ZStack {
                Color("Background").ignoresSafeArea()
                
                VStack {
                    Text(recipeName)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color(.black))
                    
                    Text("Recipe details will go here soon!")
                        .foregroundColor(.white)
                }
            }
        }
    }


