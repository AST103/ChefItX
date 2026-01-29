//
//  SearchViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/17/24.
//

import Foundation

class SearchViewModel: ObservableObject {
    private let BASE_URL = "https://api.spoonacular.com"
    private let ACCESS_KEY = "2a5484fa4bce4e009ffc0c002b32ce22"
    private let RECIPES_COUNT = 20
    
    @Published var recipes: [Recipe] = []

    @MainActor func searchRecipes(searchText: String) async {
        guard let query = searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(BASE_URL)/recipes/complexSearch?query=\(query)&number=\(RECIPES_COUNT)&apiKey=\(ACCESS_KEY)") else {
            print("Invalid URL or query")
            return
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedResponse = try JSONDecoder().decode(SearchResponse.self, from: data)
            self.recipes = decodedResponse.results
        } catch {
            print("Error fetching or decoding data: \(error)")
        }
    }
}

