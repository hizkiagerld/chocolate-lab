//
//  TrendingCard.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct TrendingCard: View {
    var imageName: String
    var title: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            
            Color.gray
            Image(imageName).resizable().scaledToFill()
                .frame(height: 100)
                .clipped()
            
            LinearGradient(
                gradient: Gradient(colors: [.clear, .black.opacity(0.8)]),
                startPoint: .center,
                endPoint: .bottom
            )
            
            Text(title)
                .font(.system(size: 16))
                .fontWeight(.bold)
                .foregroundColor(Color("TextSplash"))
                .padding(8)
        }
        .cornerRadius(10)
    }
}

#Preview {
    TrendingCard(imageName: "Choco1", title: "Sample Pudding")
}
