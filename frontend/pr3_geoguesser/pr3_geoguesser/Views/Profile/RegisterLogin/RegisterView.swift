import SwiftUI

struct RegisterView: View {
    @State private var username: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var passwordsMatch: Bool = true
    
    // To show a success or error message
    @State private var registrationMessage: String = ""
    @State private var showAlert: Bool = false
    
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
                
                // Register Fields
                VStack(spacing: 15) {
                    TextField("Username", text: $username)
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                    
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
                    
                    SecureField("Confirm Password", text: $confirmPassword)
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(10)
                      //  .foregroundColor(.white)
                        .onChange(of: confirmPassword) { _ in
                            passwordsMatch = password == confirmPassword
                        }
                    
                    
                    
                    if !passwordsMatch {
                        Text("Passwords do not match")
                            .foregroundColor(.red)
                            .font(.footnote)
                    }
                    
                    // Register Button
                    Button(action: {
                        //change behavior once DB is connected
                        print("Registering new account")
                        
                        //call the insert method here
                        Task {
                            print("before")
                                await registerUser()
                            print("after")
                            print (registrationMessage)
                            }
                        
                    }) {
                        Text("Register")
                    }
                    .buttonStyle(Login(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.top, 10)
                    .alert(isPresented: $showAlert) {
                        Alert(
                            title: Text("Registration Status"),
                            message: Text(registrationMessage),
                            dismissButton: .default(Text("OK"))
                        )
                    }
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
        }
    }
    
    // Async method to register the user
        func registerUser() async {
            
            let newUser = User(
                id: nil, // gets generated in DB
                email: email,
                userName: username,
                password: password,
                highestScore: 0,
                isAdmin: false,
                userChallenges: [],
                pfpUrl: "" // Replace with actual profile URL if necessary
            )
            
            do {
                // Attempt to insert the user
                let createdUser = try await Factory.createUserService().insertUser(user: newUser)
                registrationMessage = "User \(createdUser.userName) registered successfully!"
            } catch {
                registrationMessage = "Registration failed: \(error.localizedDescription)"
            }
            
            showAlert = true
        }

}

#Preview {
    RegisterView()
}
