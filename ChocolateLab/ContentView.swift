//
//  ContentView.swift
//  GuitarGuide
//
//  Created by Hizkia Gerald Garibaldi on 17/06/26.
//

import SwiftUI
	
struct ContentView: View {
    @State private var isShowingSplash = true
    var body: some View {
            ZStack {
                if isShowingSplash {
                               SplashScreen()
                        .transition(.opacity)
                                   } else {
                                       MainContainerView()
                                   }
                               }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation(.easeOut(duration: 0.5)) {
                        isShowingSplash = false
                                       }
                                   }
                               }
                           }
                       }

#Preview {
    ContentView()
}
