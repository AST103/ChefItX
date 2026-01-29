//
//  SearchPage.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/17/24.
//
import SwiftUI

struct SearchPage: View {
    @State private var searchText = ""
    @EnvironmentObject var searchViewModel: SearchViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                HStack {
                    TextField("Search Recipes", text: $searchText)
                        .padding(.horizontal)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                    Button(action: {
                        Task {
                            await searchViewModel.searchRecipes(searchText: searchText)
                        }
                    }) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                            .padding()
                    }
                }
                .padding(.horizontal)

                if !searchText.isEmpty && searchViewModel.recipes.isEmpty {
                    Text("No results found for '\(searchText)'.")
                        .foregroundColor(.gray)
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            ForEach(searchViewModel.recipes, id: \.id) { recipe in
                                NavigationLink(destination: RecipeDetailsPage(viewModel: RecipeDetailsViewModel(recipe: recipe))) {
                                    RecipeItem(viewModel: RecipeItemViewModel(recipe: recipe))
                                }
                                .buttonStyle(PlainButtonStyle()) // This ensures the navigation link takes full width
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Search Results")
        }
    }
}

    
#Preview {
    SearchPage()
        .environmentObject(SearchViewModel())
}
