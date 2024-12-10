import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var loginStatus: String = ""
    
    private let userService = Factory.createUserService()
    
    @EnvironmentObject var accessControlManager: AccessControlManager
    @State private var navigateToHome = false // Track navigation state
    
    var body: some View {
        NavigationStack {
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
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                        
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
                                .foregroundColor(.black)
                                .font(.footnote)
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
            .navigationDestination(isPresented: $navigateToHome) {
                HomeView(viewModel: ProfileViewModel())
                    .environmentObject(accessControlManager)
            }
            .navigationBarBackButtonHidden(true)
        }
        .onAppear() {
            //call whoami
            Task {
                await authorizeAtAppStart()
            }
        }
    }
    
    private func handleLogin() async {
        guard !email.isEmpty, !password.isEmpty else {
            loginStatus = "Please enter a valid email and password."
            return
        }

        do {
            if let user = try? await userService.logIn(email: email, password: password) {
                
                await MainActor.run {
                    accessControlManager.isNotLoggedIn = false
                    print("isNotLoggedIn: \(accessControlManager.isNotLoggedIn)")
                    
                    accessControlManager.currentUser = user
                    print("isLocked: \(accessControlManager.isLocked)")
                    
                    if user.isAdmin {
                        accessControlManager.isLocked = false
                        
                        loginStatus = "Admin login successful."
                    } else {
                        loginStatus = "User login successful."
                    }
                    
                    // Trigger automatic navigation to HomeView on successful login
                    navigateToHome = true
                }
            } else {
                loginStatus = "Invalid email or password."
            }
        }
    }
    
    private func authorizeAtAppStart() async {
        do {
            let currentUser = try await userService.getCurrentUser()
            //print(currentUser)
            
            await MainActor.run {
                accessControlManager.currentUser = currentUser
                accessControlManager.isNotLoggedIn = false
                accessControlManager.isLocked = currentUser.isAdmin ? false : true
                
                navigateToHome = true
            }
        } catch {
            print("Error authorizing user: \(error)")
            await MainActor.run {
                accessControlManager.isNotLoggedIn = true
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
        .environmentObject(AccessControlManager.globalAccessManager)
}
