import SwiftUI

struct ProfileSettingsView: View {
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Spacer().frame(height: 80)
                    
                    // Profile Picture
                    VStack {
                        ProfileSettingsImage(image: Image("emoemoji"))
                            .frame(width: 200)
                            .clipShape(Circle())
                            .scaleEffect(3)
                        Spacer().frame(height: 80)
                        Button(action: {
                            // Add action to change profile picture
                        }) {
                            Text("Change")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    }
                    
                    Spacer().frame(height: 60)
                    
                    
                    HStack {
                        Text("High Score:")
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                        Text("12345") // Replace with dynamic value if needed
                            .foregroundColor(.white)
                    
                    }
                    .padding(.horizontal, 40)
                    
                    // Username
                    HStack {
                        Text("Username")
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                        
                        Button(action: {
                            // Add action to change username
                        }) {
                            Text("Change")
                        }
                        .frame(width: 80)
                        
                        
                        
                    }
                    .padding(.horizontal, 40)
                   
                    // Change Password Button
                    Button(action: {
                        // Add action to change password
                    }) {
                        Text("Change Password")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
                    .padding(.top, 30)
                    
                    Spacer()
                }
                
            }
        }
    }
}



#Preview {
    ProfileSettingsView()
}
