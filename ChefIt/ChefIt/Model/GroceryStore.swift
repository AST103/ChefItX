//
//  GroceryStore.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/23/24.
//

import Foundation
import MapKit

struct GroceryStore: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
}
