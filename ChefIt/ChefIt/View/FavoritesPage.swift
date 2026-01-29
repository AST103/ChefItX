//
//  FavoritesPage.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/17/24.
//

import SwiftUI

struct FavoritesPage: View {
    @StateObject var favoritesViewModel = FavoritesPageViewModel()

    var body: some View {
        List(favoritesViewModel.favoriteRecipes) { recipe in
            //RecipeItem(recipe: recipe).environmentObject(favoritesViewModel)
        }
        .navigationTitle("Favorites")
    }
}


#Preview {
    FavoritesPage()
}
