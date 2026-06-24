//
//  MainContainerView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 19/06/26.
//

import SwiftUI

struct MainContainerView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem{
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                
            
            FavoritesView()
                .tabItem{
                    Image(systemName: "bookmark.fill")
                    Text("Favorites")
                }
                
                
                
        }
        
        .tint(Color("Sephia Primary"))
    }
}

#Preview {
    MainContainerView()
}
