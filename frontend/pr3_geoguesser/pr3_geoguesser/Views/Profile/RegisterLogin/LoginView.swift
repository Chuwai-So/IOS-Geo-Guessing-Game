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
                    
                    // Apple ID Sign-In Button
                    SignInWithAppleButton(
                        .signIn,
                        onRequest: { request in
                            request.requestedScopes = [.fullName, .email]
                        },
                        onCompletion: { result in
                            switch result {
                            case .success(let authResults):
                                handleAppleSignIn(authResults)
                            case .failure(let error):
                                loginStatus = "Apple ID login failed: \(error.localizedDescription)"
                            }
                        }
                    )
                    .signInWithAppleButtonStyle(.white)
                    .frame(width: 280, height: 45)
                    .cornerRadius(10)
                    
                    // Display login status
                    Text(loginStatus)
                        .foregroundColor(.white)
                        .font(.subheadline)
                    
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
    
    // Handle Apple ID authentication response
    private func handleAppleSignIn(_ authResults: ASAuthorization) {
        switch authResults.credential {
        case let appleIDCredential as ASAuthorizationAppleIDCredential:
            let userID = appleIDCredential.user
            let fullName = appleIDCredential.fullName
            let email = appleIDCredential.email
            
            self.appleUserID = userID
            self.appleUserName = "\(fullName?.givenName ?? "") \(fullName?.familyName ?? "")"
            self.loginStatus = "Logged in as \(self.appleUserName ?? "User")"
            
            saveAppleUserDetails(userID: userID, fullName: fullName, email: email)
            
        default:
            loginStatus = "Unexpected authorization type."
        }
    }
    
    private func saveAppleUserDetails(userID: String, fullName: PersonNameComponents?, email: String?) {
        print("Apple ID: \(userID), Name: \(fullName?.formatted() ?? "N/A"), Email: \(email ?? "N/A")")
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
