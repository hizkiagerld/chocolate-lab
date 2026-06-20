//
//  Component.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack (spacing: 20) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 45, height: 45)
                .foregroundColor(.black)
            
            Text("What are you craving?")
                .font(.system(size: 32))
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            
            Spacer()
            
            Image(systemName: "bell.circle.fill")
                .font(.system(size: 32))
                .font(.title2)
                .foregroundColor(Color(red: 0.1, green: 0.1, blue: 0.1))
        }
        .padding(.top, 10)
    }
}

#Preview {
    HeaderView()
}
