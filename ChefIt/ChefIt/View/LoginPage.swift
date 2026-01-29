//
//  LoginPage.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import SwiftUI
import Firebase

struct LoginPage: View {
    
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @State private var email = ""
    @State private var password = ""
    //@State private var loginSuccess = false
    
    var body: some View {
        VStack {
                HStack{
                    Text("Welcome back")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.leading)
                        .padding()
                    
                    Spacer()
                }
            
            HStack{
                Image(systemName: "mail")
                TextField("Email", text: $email)
                
                Spacer()
                
                Image(systemName: "checkmark")
                    .fontWeight(.bold)
                    .foregroundColor(.red)
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(lineWidth: 2)
                    .foregroundColor(.black)
            )
        
            HStack{
                Image(systemName: "lock")
                SecureField("Password", text: $password)
                
                Spacer()
                
                Image(systemName: "checkmark")
                    .fontWeight(.bold)
                    .foregroundColor(.red)
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(lineWidth: 2)
                    .foregroundColor(.black)
            )
                  
                  Button(action: {
                      authViewModel.login(email: email, password: password)
                  }) {
                      Text("Login")
                          .frame(maxWidth: .infinity)
                          .padding()
                          .background(Color.black)
                          .foregroundColor(.white)
                          .cornerRadius(10)
                  }
                  .padding()
                  
                  NavigationLink(destination: SignupPage()) {
                      Text("Don't have an account? Sign up")
                          .foregroundColor(.blue)
                  }
              }
              .padding()
              //.navigationBarTitle("Login")
//              .onReceive(authViewModel.$loginSuccess) { success in
//                              loginSuccess = success
//                          }
        }
    }

#Preview {
    LoginPage()
        .environmentObject(AuthenticationViewModel())
}
