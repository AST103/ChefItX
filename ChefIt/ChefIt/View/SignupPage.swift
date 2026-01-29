//
//  SignupPage.swift
//  ChefIt
//
//  Created by Arman Stepanyan on 4/14/24.
//

import SwiftUI
import Firebase

struct SignupPage: View {
    
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @EnvironmentObject var feedPageViewModel : FeedViewModel
    @State private var email = ""
    @State private var password = ""
    @State private var signupSuccess = false
    
    var body: some View {
        VStack {
            HStack{
                Text("Create an account")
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
                authViewModel.signup(email: email, password: password)
            }) {
                Text("Sign up")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
            
//            NavigationLink(destination: FeedPage(feedPageViewModel: FeedViewModel()) , isActive: $signupSuccess) {
//                Text("Success!")
//            }
        }
        .padding()
    }
}

#Preview {
    SignupPage()
        .environmentObject(AuthenticationViewModel())
}
