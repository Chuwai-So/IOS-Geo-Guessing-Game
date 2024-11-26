import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var loginStatus: String = ""
    
    private let userService = Factory.createUserService()
    
    @EnvironmentObject var accessControlManager: AccessControlManager
    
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
                            
                            Task {
                                await handleLogin()
                            }
                            print("Logging in with email and password")
                            print(loginStatus)
                            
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
        }.navigationBarBackButtonHidden(true)
    }


private func handleLogin() async{
    guard !email.isEmpty, !password.isEmpty else {
        loginStatus = "Please enter a valid email and password."
        return
    }
    do {
        let user = try await userService.getUserByEmail(email: email)
        if user.password == password {
            loginStatus = "Login successful."
            
            DispatchQueue.main.async {
                accessControlManager.isNotLoggedIn = false
                
                if (user.isAdmin){
                    accessControlManager.isLocked = false
                }
             
            }
        } else {
            loginStatus = "Invalid email or password."
            var password = user.password ?? "No password found"
            print(password)
        }
    } catch {
        loginStatus = "Error: \(error)"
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
            .environmentObject(AccessControlManager())
}
