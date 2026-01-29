//
//  RecipeDetailsViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/22/24.
//

import Foundation
class RecipeDetailsViewModel: ObservableObject {
    @Published var recipe: Recipe
    
    init(recipe: Recipe) {
        self.recipe = recipe
    }
}
