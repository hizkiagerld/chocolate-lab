//
//  HomeView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 19/06/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
            NavigationStack{
                ZStack {
                    Color("Background").ignoresSafeArea()
                    
                    VStack(spacing: 0){
                        HeaderView()
                            .padding(.horizontal, 10)
                            .padding(.bottom, 10)
                        
                        SearchBarView()
                            .padding(.horizontal, 10)
                            .padding(.bottom, 10)
                        
                        ScrollView {
                            VStack(spacing: 24) {
                                TrendingSectionView()
                                    .padding(.bottom, 10)
                                
                                TopRecipesSectionView()
                                
                                LatestRecipesView()
                            }
                            .padding(.horizontal, 10)
                        }
                    }
                }
            }
        
    }
}

#Preview {
    HomeView()
}
