//
//  ProfilePage.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/17/24.
//

import SwiftUI

struct ProfilePage: View {
    @ObservedObject var viewModel: ProfilePageViewModel
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @State private var showingImagePicker = false
    
    var body: some View {
        ScrollView { // Use ScrollView for better content management
            VStack(spacing: 20) { // Increase spacing for better visual separation
                // Profile Image and Information Container
                HStack {
                    Spacer()
                    VStack {
                        // Profile Image
//                        AsyncImage(url: URL(string: viewModel.profile.profilePictureURL)) { image in
//                            image.resizable()
//                        } placeholder: {
//                            Circle().fill(LinearGradient(gradient: Gradient(colors: [.gray, .secondary]), startPoint: .topLeading, endPoint: .bottomTrailing))
//                        }
//                        .frame(width: 120, height: 120)
//                        .clipShape(Circle())
//                        .shadow(radius: 5)
                        
                        Image(uiImage: viewModel.profileImage ?? UIImage(systemName: "person.circle")!)
                                     .resizable()
                                     .scaledToFill()
                                     .frame(width: 100, height: 100)
                                     .clipShape(Circle())
                                     .onTapGesture {
                                         showingImagePicker = true
                                     }
                                     .sheet(isPresented: $showingImagePicker) {
                                         ImagePicker(selectedImage: $viewModel.profileImage)
                                     }
                    
                        // Name and Location
                        VStack(alignment: .leading, spacing: 8) {
                            TextField("First Name", text: $viewModel.profile.firstName)
                                .textFieldStyle(.roundedBorder)
                                .padding()
                            TextField("Last Name", text: $viewModel.profile.lastName)
                                .textFieldStyle(.roundedBorder)
                                .padding()
                            TextField("City", text: $viewModel.profile.city)
                                .textFieldStyle(.roundedBorder)
                                .padding()
                            TextField("State", text: $viewModel.profile.state)
                                .textFieldStyle(.roundedBorder)
                                .padding()
                        }
                        .background(RoundedRectangle(cornerRadius: 10).fill(Color.clear).shadow(radius: 2))
                    }
                    Spacer()
                }
                
                // Stats Box
                HStack {
                    EditableStatBox(title: "Favorites", value: $viewModel.profile.favoriteRecipesCount)
                    EditableStatBox(title: "Member Since", value: $viewModel.profile.memberSince)
                    EditableStatBox(title: "Favorite Dish", value: $viewModel.profile.favoriteDish)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 10).fill(LinearGradient(gradient: Gradient(colors: [Color.white.opacity(0.5), Color.secondary.opacity(0.5)]), startPoint: .top, endPoint: .bottom)).shadow(radius: 3))
                
                
                
//                // Favorite Recipes Image with more visual appeal
//                NavigationLink(destination: FavoritesPage()) {
//                    Image("favoriteFood")
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .frame(height: 200)
//                        .clipped()
//                        .cornerRadius(15)
//                        .shadow(radius: 5)
//                }
            }
            .padding()
            
            Button("Logout") {
            authViewModel.logout()
            }
            .padding()
            .foregroundColor(.white)
            .background(Color.red)
            .cornerRadius(10)
            .shadow(radius: 5)
            
        }
        .background(LinearGradient(gradient: Gradient(colors: [Color.red.opacity(0.3), Color.black.opacity(0.3)]), startPoint: .top, endPoint: .bottom).edgesIgnoringSafeArea(.all))
    }
}

struct EditableStatBox<Value: LosslessStringConvertible>: View {
    var title: String
    @Binding var value: Value
    
    var body: some View {
        VStack {
            Text(title.uppercased())
                .font(.caption)
                .foregroundColor(.primary)
            TextField(title, text: Binding(
                get: { String(value) },
                set: { value = Value($0) ?? value }
            ))
            .textFieldStyle(.roundedBorder)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(RoundedRectangle(cornerRadius: 10).fill(Color.white.opacity(0.5)).shadow(radius: 3))
    }
}


#Preview {
    ProfilePage(viewModel: ProfilePageViewModel())
}
