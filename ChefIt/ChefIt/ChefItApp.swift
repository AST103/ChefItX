//
//  ChefItApp.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import SwiftUI
import Firebase

@main
struct ChefItApp: App {
    
    @State private var isLoggedIn = false
    
    @StateObject var authViewModel = AuthenticationViewModel()
    @StateObject var searchViewModel = SearchViewModel()
    @StateObject var feedViewModel = FeedViewModel()
    @StateObject var mapViewModel = MapViewModel()
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
           ContentView()
                .environmentObject(authViewModel)
                .environmentObject(searchViewModel)
                .environmentObject(feedViewModel)
                .environmentObject(mapViewModel)
        }
        //ContentView()
        
    }
}
