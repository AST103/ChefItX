//
//  FeedPage.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import SwiftUI

struct FeedPage: View {
    @EnvironmentObject var feedPageViewModel: FeedViewModel
    
    var body: some View {
        NavigationStack{
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(feedPageViewModel.recipes, id: \.id) { recipe in
                        NavigationLink(destination: RecipeDetailsPage(viewModel: RecipeDetailsViewModel(recipe: recipe))) {
                            RecipeItem(viewModel: RecipeItemViewModel(recipe: recipe))
                        }
                        .buttonStyle(PlainButtonStyle()) // Ensure the NavigationLink takes full width
                    }
                }
                .padding()
            }
            .task {
                if feedPageViewModel.recipes.isEmpty {
                    await feedPageViewModel.fetchRandomRecipes()
                }
            }
            .refreshable {
                await feedPageViewModel.fetchRandomRecipes()
            }
        }
    }
}


#Preview {
    FeedPage()
        .environmentObject(FeedViewModel())
}
