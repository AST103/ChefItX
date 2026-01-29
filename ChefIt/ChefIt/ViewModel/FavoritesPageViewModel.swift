//
//  FavoritesPageViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/25/24.
//

import Foundation

class FavoritesPageViewModel: ObservableObject {
    @Published var favoriteRecipes: [Recipe]

    private let favoritesFilePath: URL

    init() {
        // First, establish the directory and file path
        let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        favoritesFilePath = directory.appendingPathComponent("favoriteRecipes.json")
        
        // Then, initialize favoriteRecipes
        // Ensure that this is done after favoritesFilePath is set
        if let loadedRecipes = try? Data(contentsOf: favoritesFilePath),
           let decodedRecipes = try? JSONDecoder().decode([Recipe].self, from: loadedRecipes) {
            self.favoriteRecipes = decodedRecipes
        } else {
            self.favoriteRecipes = []
        }
    }
    
    private func saveFavorites() {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(favoriteRecipes)
            try data.write(to: favoritesFilePath)
        } catch {
            print("Failed to save favorite recipes: \(error)")
        }
    }
}

