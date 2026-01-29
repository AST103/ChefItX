//
//  SearchResponse.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/25/24.
//

import Foundation

struct SearchResponse: Codable {
    let number: Int
    let results: [Recipe]
    let totalResults: Int
}
