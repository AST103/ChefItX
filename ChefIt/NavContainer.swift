//
//  AppNavContainer.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/17/24.
//

import SwiftUI

struct NavContainer: View {
    
    var body: some View {
        NavigationStack  {
            MainTabView()
        }
    }
}

#Preview {
    NavContainer()
}
