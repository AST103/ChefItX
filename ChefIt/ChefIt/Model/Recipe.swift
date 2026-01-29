//
//  Recipe.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import Foundation

struct Recipe: Codable, Equatable, Identifiable {
    let id: Int
    let title: String
    let image: String?
    let instructions: String?
    //var isFavorite: Bool // Whether the recipe is favorited or not
    let spoonacularSourceUrl: String?
}
