import SwiftUI
import AuthenticationServices

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var appleUserID: String?
    @State private var appleUserName: String?
    @State private var loginStatus: String = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background Gradient
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    // Title
                    Text("VenloGuesser")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    LogoView(image: Image("Image"))
                    
                        .frame(width: 280, height: 280)
                        .cornerRadius(10)
                    
                    // Display login status
                    Text(loginStatus)
                        .foregroundColor(.white)
                        .font(.subheadline)
                    
                    
                    // Email & Password Login Fields
                    VStack(spacing: 15) {
                        TextField("Email", text: $email)
                            .padding()
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                        
                        SecureField("Password", text: $password)
                            .padding()
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                        
                        // Login Button
                        Button(action: {
                            print("Logging in with email and password")
                        }) {
                            Text("Login")
                        }
                        .buttonStyle(Login(backgroundColor: ColorsEnum.orangeColor))
                        .padding(.top, 10)
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer()
                    
                    // Bottom text with navigation link
                    HStack {
                        Text("Don't have an account?")
                            .foregroundColor(.white)
                            .font(.footnote)
                        
                        NavigationLink(destination: RegisterView()) {
                            Text("Sign Up")
                                .foregroundColor(.black) // Set color to black
                                .font(.footnote)
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
        }
    }
}
    
    // Handle Apple ID authentication response
    
    struct Login: ButtonStyle {
        let backgroundColor: Color
        
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .padding()
                .frame(width: 320, height: 45)
                .background(backgroundColor)
                .foregroundColor(.white)
                .cornerRadius(10)
                .scaleEffect(configuration.isPressed ? 1.05 : 1)
                .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
        }
    }


#Preview {
    LoginView()
}
