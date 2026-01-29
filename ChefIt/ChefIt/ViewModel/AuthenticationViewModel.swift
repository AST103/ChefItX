//
//  AuthenticationViewModel.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import Foundation
import Firebase

class AuthenticationViewModel: ObservableObject {
    
      @Published var isAuthenticated = false
    
    init() {
        Auth.auth().addStateDidChangeListener { [weak self] (auth, user) in
            if let user = user {
                self?.isAuthenticated = true
                print("User is signed in with uid:", user.uid)
            } else {
                self?.isAuthenticated = false
                print("User is signed out")
            }
        }
    }
    
    func login(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { Result, error in
            if error != nil {
                print(error!.localizedDescription)
            } else {
                self.isAuthenticated = true
            }
        }
    }
    
    func signup(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if error != nil {
                print(error!.localizedDescription)
            } else {
                self.isAuthenticated = true
            }
        }
    }
    
    // Logout Function
    func logout() {
        do {
            try Auth.auth().signOut()
            isAuthenticated = false
            NotificationCenter.default.post(name: NSNotification.Name("UserDidLogout"), object: nil)
        } catch let signOutError as NSError {
            print("Error signing out: %@", signOutError)
        }
    }
}
