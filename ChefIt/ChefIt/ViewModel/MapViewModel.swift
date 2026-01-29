//
//  MapViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/23/24.
//

import SwiftUI
import MapKit


class MapViewModel: ObservableObject {
    @Published var stores: [GroceryStore] = [
        GroceryStore(name: "Trader Joe's", coordinate: CLLocationCoordinate2D(latitude: 34.02792549019529, longitude: -118.28465634084006)),
        GroceryStore(name: "Smart & Final", coordinate: CLLocationCoordinate2D(latitude: 34.024084196247614, longitude: -118.28843289091593)),
        GroceryStore(name: "Superior Grocers", coordinate: CLLocationCoordinate2D(latitude: 34.00557186274743, longitude: -118.29263716263337)),
        GroceryStore(name: "Sc La 99 Market", coordinate: CLLocationCoordinate2D(latitude: 34.02054500491262, longitude: -118.27306701168906)),
        GroceryStore(name: "Christina's Market", coordinate: CLLocationCoordinate2D(latitude: 34.031959502265366, longitude: -118.29158933989261)),
        GroceryStore(name: "John's Market", coordinate: CLLocationCoordinate2D(latitude: 34.012193251782826, longitude: -118.30238784518895)),
        GroceryStore(name: "Pic 'n Go", coordinate: CLLocationCoordinate2D(latitude: 34.02291972098838, longitude: -118.26128290935519))
    ]
}
