//
//  FavoriteLargeCard.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 19/06/26.
//

import SwiftUI

struct FavoriteLargeCard: View {
    var imageName: String
    var title: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            
            
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .frame(height: 220)
                .clipped()
            
            
            LinearGradient(
                gradient: Gradient(colors: [.clear, Color("Sephia Primary").opacity(0.8)]),
                startPoint: .center,
                endPoint: .bottom
            )
            
            
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(20)
        }
        .cornerRadius(20)
    }
}

#Preview {
    FavoriteLargeCard(imageName: "Chocolate Cake", title: "Chocolate Cake")
}
