//
//  MapView.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/23/24.
//

import SwiftUI
import MapKit

struct MapView: View {
    @ObservedObject var viewModel: MapViewModel

    var body: some View {
        Map(coordinateRegion: .constant(MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 34.0394, longitude: -118.2327), span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))), annotationItems: viewModel.stores) { store in
            MapAnnotation(coordinate: store.coordinate) {
                VStack {
                    Image(systemName: "mappin.circle.fill")
                        .font(.title)
                        .foregroundColor(.red)
                    Text(store.name)
                        .fixedSize()
                }
            }
        }
        .ignoresSafeArea(edges: .all)
        .accentColor(.green)
    }
}





//#Preview {
//    MapView()
//}
