//
//  PhotoGalleryView.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/23/24.
//

import SwiftUI
import PhotosUI

struct PhotoGalleryPage: View {
    @StateObject private var viewModel = PhotoGalleryViewModel()
    @State private var isPresentingPicker = false
    @State private var pickerResults = [PhotosPickerItem]()

    var body: some View {
        VStack {
            ScrollView {
                ForEach(viewModel.images, id: \.self) { image in
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                }
            }
            
            Button("Add Photo") {
                isPresentingPicker = true
            }
            .padding()
            .photosPicker(isPresented: $isPresentingPicker, selection: $pickerResults, matching: .images)
            .onChange(of: pickerResults) { newResults in
                for result in newResults {
                    viewModel.appendNewPhoto(from: result)
                }
            }
        }
        .navigationTitle("Photo Gallery")
    }
}




#Preview {
    PhotoGalleryPage()
}
