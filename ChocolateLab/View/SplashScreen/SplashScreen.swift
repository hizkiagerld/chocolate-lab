//
//  PersonalInterest.swift
//  GuitarGuide
//
//  Created by Hizkia Gerald Garibaldi on 17/06/26.
//

import SwiftUI

struct SplashScreen: View {
    var body: some View {
        ZStack{
            Color("BackgroundSplash").ignoresSafeArea()
        
            Image("SplashScreenImage")
                            .resizable()
                            .scaledToFill()
                            .ignoresSafeArea()
                            .opacity(0.3)
        
            
            VStack (spacing: 32){
                Text("ChocolateLab")
                    .fontWeight(.bold)
                    .font(.system(size: 40))
                    .foregroundStyle(Color("TitleTextSplash"))
                
                
                Text("Let’s make your own\nchocolate snacks!")
                    .font(.system(size: 24))
                    .foregroundStyle(Color("TextSplash"))
                    .multilineTextAlignment(.center)
                    .fontWeight(.bold)
            }
        }
    }
}

#Preview {
    SplashScreen()
}
