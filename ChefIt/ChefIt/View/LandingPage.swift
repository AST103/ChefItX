import SwiftUI

struct LandingPage: View {
    
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    var body: some View {
        NavigationView{
            ZStack {
                // Background image or color
                Color.white // Change to your desired background color or image
                
                VStack {
                    // Large text/quote at the top
                    Text("Turn your cravings into creations")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    // Image below the text
                    Image("LandingImage")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 350, height: 350)
                        .padding()
                    
                    // Signup and login boxes
                    VStack(spacing: 20) {
                        NavigationLink(destination: SignupPage()) {
                            Text("Sign up")
                                .font(.title2)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        
                        NavigationLink(destination: LoginPage()) {
                            Text("Login")
                                .font(.title2)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.black)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                }
            }
            .edgesIgnoringSafeArea(.all) // Ignore safe area to cover full screen
        }
    }
}

#Preview {
    LandingPage()
}
