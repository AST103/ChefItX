//
//  ProfilePageViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/22/24.
//

import Foundation
import UIKit

class ProfilePageViewModel: ObservableObject {
    @Published var profile : Profile =  Profile(firstName: "", lastName: "", city: "", state: "", favoriteDish: "", memberSince: "", favoriteRecipesCount: 0) {
        didSet {
            save()
        }
    }
    @Published var profileImage: UIImage? {
        didSet {
            saveImageToPersistentStorage(profileImage)
        }
    }
    
    private let profileFilePath : URL
    private let profileImagePath: URL
    
    init() {
        let directory = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask).first!
        
        profileFilePath = directory.appendingPathComponent("profile.json")
        profileImagePath = directory.appendingPathComponent("profileImage.png")
        
        if let loadedProfile = load() { // if an array of Flashcard is returned, set the property to the return value
            profile = loadedProfile
        }
        profileImage = loadImage()
    }
    
    private func saveImageToPersistentStorage(_ image: UIImage?) {
         guard let image = image, let imageData = image.pngData() else { return }
         do {
             try imageData.write(to: profileImagePath)
         } catch {
             print("Failed to save image: \(error)")
         }
     }

     func loadImage() -> UIImage? {
         do {
             let data = try Data(contentsOf: profileImagePath)
             return UIImage(data: data)
         } catch {
             print("Failed to load image: \(error)")
             return nil
         }
     }

    
    // Attempts to read from disk and decodes from JSON into Swift Objects
    private func load() -> Profile? {
        do {
            let data = try Data(contentsOf: profileFilePath) // load the contents
            let decoder = JSONDecoder() // decode the data into a native Swift object
            let flashcards = try decoder.decode(Profile.self, from: data)
            return flashcards
        } catch {
            print(error)
            return nil
        }
    }
    
    // Attempts to encode Swift objects into JSON and saves to disk
    private func save() {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(profile) // this returns a Data object
            try data.write(to: profileFilePath)
        } catch {
            print(error)
        }
    }
}

