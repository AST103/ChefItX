//
//  RecipeItemViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/22/24.
//

import Foundation
import UIKit
class RecipeItemViewModel: ObservableObject {
    @Published var recipe: Recipe
    @Published var isFavorite: Bool = false

    init(recipe: Recipe) {
        self.recipe = recipe
        // Assume loading the favorite state from storage or another source
        // This could be replaced with actual logic to check if the recipe is favorited.
        self.isFavorite = UserDefaults.standard.bool(forKey: "favorite_\(recipe.id)")
    }
    
    func toggleFavorite() {
        isFavorite.toggle()
        // Persist this favorite state change
        UserDefaults.standard.set(isFavorite, forKey: "favorite_\(recipe.id)")
    }
    
    func copyToClipboard() {
        UIPasteboard.general.string = recipe.spoonacularSourceUrl
        // Optionally, inform the user that the item has been copied.
    }
}
