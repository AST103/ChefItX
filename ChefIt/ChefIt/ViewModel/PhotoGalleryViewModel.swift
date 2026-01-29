//
//  PhotoGalleryViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/23/24.
//

import Foundation
import SwiftUI
import PhotosUI

class PhotoGalleryViewModel: ObservableObject {
    @Published var images: [UIImage] = []
    private let imagesDirectoryURL: URL

    init() {
        let fileManager = FileManager.default
        let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        imagesDirectoryURL = documentsDirectory.appendingPathComponent("GalleryImages")
        
        if !fileManager.fileExists(atPath: imagesDirectoryURL.path) {
            try? fileManager.createDirectory(at: imagesDirectoryURL, withIntermediateDirectories: true)
        }
        
        loadImages()
    }

    func appendNewPhoto(from pickerResult: PhotosPickerItem) {
        Task {
            guard let data = try? await pickerResult.loadTransferable(type: Data.self),
                  let image = UIImage(data: data) else {
                return
            }
            DispatchQueue.main.async {
                self.images.append(image)
                self.saveImage(image)
            }
        }
    }

    private func saveImage(_ image: UIImage) {
        guard let data = image.jpegData(compressionQuality: 1.0) else { return }
        let fileName = UUID().uuidString + ".jpeg"
        let fileURL = imagesDirectoryURL.appendingPathComponent(fileName)
        
        try? data.write(to: fileURL)
    }

    private func loadImages() {
        guard let imageURLs = try? FileManager.default.contentsOfDirectory(at: imagesDirectoryURL, includingPropertiesForKeys: nil, options: .skipsHiddenFiles) else { return }

        for url in imageURLs {
            if let imageData = try? Data(contentsOf: url), let image = UIImage(data: imageData) {
                DispatchQueue.main.async {
                    self.images.append(image)
                }
            }
        }
    }
}

