//
//  MainTabView.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/17/24.
//

import SwiftUI

struct MainTabView: View {
    
    @StateObject var feedViewModel = FeedViewModel()
    @StateObject var authViewModel = AuthenticationViewModel()
    @StateObject var searchViewModel = SearchViewModel()
    @StateObject var profileViewModel = ProfilePageViewModel()
    @StateObject var mapViewModel = MapViewModel()
    
    
    var body: some View {
        TabView {
            FeedPage()
                .tabItem {
                    Label("Home", systemImage: "field.of.view.wide")
                }
            SearchPage()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
//            FavoritesPage()
//                .tabItem {
//                    Label("Favorites", systemImage: "star.circle")
//                }
            MapView(viewModel: mapViewModel)
                .tabItem {
                    Label("Map", systemImage: "map")
                }
            PhotoGalleryPage()
                .tabItem {
                    Label("Gallery", systemImage: "photo.on.rectangle")
                }
            ProfilePage(viewModel: profileViewModel)
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
    }
}

#Preview {
    MainTabView()
}
