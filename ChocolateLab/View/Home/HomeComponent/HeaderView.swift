//
//  Component.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct HeaderView: View {
    @State private var isShowingAddView: Bool = false
    
    var body: some View {
        HStack (spacing: 15) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 45, height: 45)
                .foregroundColor(.black)
            
            Text("What will you bake today?")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(Color("Sephia Primary"))
            
            
            Button(action: {
                isShowingAddView = true
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(Color("Sephia Primary"))
            }
            .sheet(isPresented: $isShowingAddView){
                AddCustomView()
            }
        }
        .padding(.top, 10)
    }
}

#Preview {
    HeaderView()
}
