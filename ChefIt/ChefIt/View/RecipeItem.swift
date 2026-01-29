//
//  RecipeItemView.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import SwiftUI
import UIKit  // Required for accessing UIPasteboard

struct RecipeItem: View {
    @ObservedObject var viewModel: RecipeItemViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            if let imageUrlString = viewModel.recipe.image, let imageURL = URL(string: imageUrlString) {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: UIScreen.main.bounds.width - 40, height: 250)
                            .cornerRadius(20)
                            .clipped()
                    case .failure:
                        placeholderImage
                    case .empty:
                        ProgressView()
                    @unknown default:
                        EmptyView()
                    }
                }
                .transition(.opacity.combined(with: .scale))
                .animation(.easeInOut, value: 0.2)
            } else {
                placeholderImage
            }

            Text(viewModel.recipe.title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
                .padding(.horizontal)

            HStack {
                favoriteButton
                Spacer()
                shareButton
            }
            .padding(.horizontal)
        }
        .padding()
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.white, Color.gray.opacity(0.1)]), startPoint: .top, endPoint: .bottom)
        )
        .cornerRadius(20)
        .shadow(color: .gray, radius: 10, x: 0, y: 2)
        .padding(.horizontal)
    }

    private var placeholderImage: some View {
        Image(systemName: "photo")
            .resizable()
            .scaledToFit()
            .frame(width: UIScreen.main.bounds.width - 40, height: 200)
            .cornerRadius(20)
            .background(Color.gray.opacity(0.3))
    }

    private var favoriteButton: some View {
        Button(action: {
            viewModel.toggleFavorite()
        }) {
            Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                .foregroundColor(viewModel.isFavorite ? .red : .gray)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(Color.white)
                .clipShape(Circle())
                .shadow(radius: 3)
        }
    }

    private var shareButton: some View {
        Button(action: viewModel.copyToClipboard) {
            Label("Share", systemImage: "square.and.arrow.up")
                .font(.headline)
                .foregroundColor(.blue)
                .labelStyle(.iconOnly)
                .frame(width: 44, height: 44)
                .background(Color.white)
                .clipShape(Circle())
                .shadow(radius: 3)
        }
    }
}




//
//#Preview {
//    RecipeItem(recipe: Recipe(id: 2111, title: "Chocolate Cake", image: "exampleImageURL", instructions: "example instructions."), onFavorite: {}, onShare: {})
//}
