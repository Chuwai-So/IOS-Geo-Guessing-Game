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
                            .frame(width: 400)
                            .clipShape(Circle())
                            .scaleEffect(4)
                            .shadow(radius: 15)
                        
                        Spacer().frame(height: 130)
                        
                        Button(action: {
                            // Add action to change profile picture
                        }) {
                            Text("Change")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    }
                    .frame(height: 280)
                    
                    Spacer().frame(height: 50)
                    
                    VStack {
                        // High Score
                        HStack {
                            Text("High Score:")
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer()
                            Text("12345") // Replace with dynamic value
                                .foregroundColor(.white)
                        }
                        .frame(height: 80)
                        .padding(.horizontal, 40)
                        
                        // Username
                        HStack {
                            Text("BigPapa") // replace with dynamic value
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer()
                            Button(action: {
                                // Add action to change username
                                
                                print("username changed")
                            }) {
                                Text("Change")
                            }
                            .buttonStyle(UISettingsButton(backgroundColor: ColorsEnum.coolWhiteColor))
                            .frame(width: 80)
                        }
                        .padding(.horizontal, 40)
                    }
                    .frame(width: 350)
                    
                    Spacer()
                    
                    // Buttons at the bottom
                    VStack(spacing: 15) {
                        
                        
                        Button(action: {
                            print("password changed")
                        }) {
                            Text("Change Password")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor)).opacity(0.9)
                        
                        NavigationLink(destination: HomeView()) {
                            Text("Back Home")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor))//.border(.black)
                    }
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct UISettingsButton: ButtonStyle {
    
    let backgroundColor: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(width: 120, height: 30)
            .background(backgroundColor)
            .foregroundColor(.white)
            .cornerRadius(10)
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
            .textCase(.uppercase)
            .fontWeight(.semibold)
            .fontWidth(.standard)
    }
}

#Preview {
    ProfileSettingsView()
}
