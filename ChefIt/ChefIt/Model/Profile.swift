//
//  Profile.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/22/24.
//

import Foundation
import UIKit

struct Profile: Codable {
    var firstName: String
    var lastName: String
    var city: String
    var state: String
    var favoriteDish: String
    var memberSince: String
    var favoriteRecipesCount: Int
    
}
