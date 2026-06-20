//
//  MainContainerView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 19/06/26.
//

import SwiftUI

enum Tab {
    case home
    case favorites
}

struct MainContainerView: View {
    @State private var selectedTab: Tab = .home
      
      var body: some View {
          ZStack(alignment: .bottom) {
              Group {
                  if selectedTab == .home {
                      HomeView()
                  } else {
                      FavoritesView()
                  }
              }
              .frame(maxWidth: .infinity, maxHeight: .infinity)
              
              CustomTabBar(selectedTab: $selectedTab)
                  .padding(.horizontal, 20)
                  .padding(.bottom, 10)
              
          }
             }
         }

struct CustomTabBar: View {
    @Binding var selectedTab: Tab
    
    var body: some View {
        HStack(spacing: 15) {
            
            HStack(spacing: 0) {
                TabBarButton(icon: "house.fill", title: "Home", isSelected: selectedTab == .home) {
                    selectedTab = .home
                }
                .frame(maxWidth: .infinity)
                
                TabBarButton(icon: "bookmark.fill", title: "Favorites", isSelected: selectedTab == .favorites) {
                    selectedTab = .favorites
                }
                .frame(maxWidth: .infinity)
            }
            .frame(height: 70)
            .background(.ultraThinMaterial, in: Capsule())
            
            
            Button(action: {
                print("Add button tapped")
            }) {
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(Color(.black))
                    .frame(width: 70, height: 70)
                    .background(.ultraThinMaterial, in: Circle())
            }
        }
    }
}

struct TabBarButton: View {
    var icon: String
    var title: String
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                
                Text(title)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundColor(isSelected ? Color(.black) : .gray)
        }
    }
}

#Preview {
    MainContainerView()
}
