//
//  ContentView.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import SwiftUI
import Firebase

struct ContentView: View {
    @StateObject var authViewModel = AuthenticationViewModel()
    @StateObject var feedViewModel = FeedViewModel()
    @StateObject var searchViewModel = SearchViewModel()
    
    @State private var isAuthenticated = false
    
    
    var body: some View {
        
        if Auth.auth().currentUser != nil {
            MainTabView().environmentObject(authViewModel)
                .environmentObject(feedViewModel)
        } else {
            LandingPage()
        }
        
    }
        
        
}

#Preview {
    ContentView()
}
