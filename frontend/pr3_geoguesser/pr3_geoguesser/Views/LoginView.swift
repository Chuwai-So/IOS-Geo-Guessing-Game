import SwiftUI
import AuthenticationServices

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    
    var body: some View {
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
                
                // Apple ID Sign-In Button
                SignInWithAppleButton(
                    .signIn,
                    onRequest: { request in
                        request.requestedScopes = [.fullName, .email]
                    },
                    onCompletion: { result in
                        // Handle Apple ID login result
                        switch result {
                        case .success(let authResults):
                            print("Authorization successful: \(authResults)")
                        case .failure(let error):
                            print("Authorization failed: \(error.localizedDescription)")
                        }
                    }
                )
                .signInWithAppleButtonStyle(.white)
                .frame(width: 280, height: 45)
                .cornerRadius(10)
                
                // Or separator
                Text("or")
                    .foregroundColor(.white)
                    .fontWeight(.medium)
                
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
                    
                    //add authentication feature
                    Button(action: {
                       
                        // Handle email and password login action
                        print("Logging in with email and password")
                    }) {
                        Text("Login")
                    }
                    .buttonStyle(Login(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.top, 10)
                }
                .padding(.horizontal, 40)
                
                Spacer()
                
                // Bottom text
                Text("Don't have an account? Sign Up")
                    .foregroundColor(.white)
                    .font(.footnote)
                    .padding(.bottom, 30)
            }
        }
    }
}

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
