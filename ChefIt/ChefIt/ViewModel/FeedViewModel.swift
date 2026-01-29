//
//  FeedViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import Foundation

struct RecipesResponse : Codable{
    let recipes: [Recipe]
}

class FeedViewModel: ObservableObject {
    private let BASE_URL = "https://api.spoonacular.com"
    private let ACCESS_KEY = "2a5484fa4bce4e009ffc0c002b32ce22"
    private let RECIPES_COUNT = 20
    
    
    @Published var recipes: [Recipe] = []
 
    // use filter to get recipes without images out
    // Function to fetch random recipes from the API
    @MainActor func fetchRandomRecipes() async {
        // Call API to fetch random recipes
        // Populate 'recipes' array with fetched recipes
         
         guard let url = URL(string: "\(BASE_URL)/recipes/random?number=\(RECIPES_COUNT)&apiKey=\(ACCESS_KEY)") else {
             print("Invalid URL")
             return
         }
       
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
           let decodedResponse = try! JSONDecoder().decode(RecipesResponse.self, from: data)
            self.recipes = decodedResponse.recipes
          
        } catch {
            print ("this data is not valid")
        }
         
//         URLSession.shared.dataTask(with: url) { data, response, error in
//             guard let data = data, error == nil else {
//                 print("Error fetching data: \(error?.localizedDescription ?? "Unknown error")")
//                 return
//             }
//             
//             do {
//                 let decoder = JSONDecoder()
//                 let receivedRecipes = try decoder.decode([Recipe].self, from: data)
//                 
//                 DispatchQueue.main.async {
//                     print(receivedRecipes)
//                     self.recipes = receivedRecipes
//                 }
//             } catch {
//                 print("Error decoding data: \(error.localizedDescription)")
//             }
//         }.resume()
        
    }
    
    // Function to toggle the favorite status of a recipe
    func toggleFavorite(for recipe: Recipe) {
        // Update 'isFavorite' property of the recipe
        if let index = recipes.firstIndex(where: { $0.id == recipe.id }) {
            //recipes[index].isFavorite.toggle()
        }
    }
}
