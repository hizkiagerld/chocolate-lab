//
//  TopRecipeCard.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct TopRecipeCard: View {
    var imageName: String
    var title: String
    
    var body: some View {
        VStack(alignment: .leading) {

            Image(imageName).resizable().scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .frame(width: 160, height:140)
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
        .frame(width: 160) 
    }
}

#Preview {
    TopRecipeCard(imageName: "Pudding", title: "Sample Pudding Pudding")
}
