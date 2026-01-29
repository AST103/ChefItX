//
//  RecipeDetailsViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/22/24.
//

// import SwiftUI
//
//struct RecipeDetailsPage: View {
//    @ObservedObject var viewModel: RecipeDetailsViewModel
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: 20) {
//                if let imageUrl = viewModel.recipe.image, let url = URL(string: imageUrl) {
//                    AsyncImage(url: url) { image in
//                        image.resizable()
//                    } placeholder: {
//                        ProgressView()
//                    }
//                    .aspectRatio(contentMode: .fit)
//                    .cornerRadius(12)
//                    .shadow(radius: 5)
//                }
//
//                Text(viewModel.recipe.title)
//                    .font(.largeTitle)
//                    .fontWeight(.bold)
//
//                Text("Instructions")
//                    .font(.title2)
//                    .padding(.top)
//
//                Text(viewModel.recipe.instructions)
//                    .padding(.vertical, 2)
//
//                Spacer()
//            }
//            .padding()
//        }
//        .navigationTitle("Recipe Details")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//}

import SwiftUI

struct RecipeDetailsPage: View {
    @ObservedObject var viewModel: RecipeDetailsViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                // Recipe Image
                if let imageUrl = viewModel.recipe.image, let url = URL(string: imageUrl) {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable()
                                 .aspectRatio(contentMode: .fill)
                                 .frame(height: 300)
                                 .clipped()
                                 .cornerRadius(12)
                                 .shadow(radius: 10)
                        case .failure(_):
                            Image(systemName: "photo.fill")
                                .foregroundColor(.gray)
                                .background(Color.secondary.opacity(0.1))
                                .cornerRadius(12)
                        case .empty:
                            ProgressView()
                        @unknown default:
                            EmptyView()
                        }
                    }
                    .transition(.opacity.combined(with: .slide))
                    .padding(.bottom, 20)
                }

                // Recipe Title
                Text(viewModel.recipe.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                    .padding(.bottom, 2)
                    .padding(.horizontal)

                // Instructions Header
                Text("Instructions")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
                    .padding(.vertical, 10)
                    .padding(.horizontal)

                // Instructions Content
                Text(viewModel.recipe.instructions ?? "No instructions available")
                    .foregroundColor(.secondary)
                    .padding(.bottom, 20)
                    .padding(.horizontal)
            }
            .padding()
            .animation(.easeInOut, value: viewModel.recipe)
        }
        .navigationTitle("Recipe Details")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemBackground).edgesIgnoringSafeArea(.all))
    }
}


//
//#Preview {
//    RecipeDetailsPage()
//}
