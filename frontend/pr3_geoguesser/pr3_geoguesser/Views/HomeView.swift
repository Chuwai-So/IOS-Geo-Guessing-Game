import SwiftUI

struct HomeView: View {
    
    let darkBlueColor = Color(red: 79 / 255, green: 157 / 255, blue: 245 / 255)
    let aquaColor = Color(red: 1 / 255, green: 220 / 255, blue: 222 / 255)
    let purpleColor = Color(red: 107 / 255, green: 134 / 255, blue: 254 / 255)
    let orangeColor = Color(red: 252 / 255, green: 186 / 255, blue: 53 / 255)
    let redColor = Color(red: 255 / 255, green: 107 / 255, blue: 89 / 255)
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                LinearGradient(
                    gradient: Gradient(colors: [purpleColor, aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .opacity(1)
                .edgesIgnoringSafeArea(.all)
                
                VStack {
                    Spacer().frame(height: 150)
                    
                    LogoView(image: Image("wopagangnamstyle"))
                    
                    Spacer().frame(height: 100)
                    
                    NavigationLink(destination: GameView()) {
                        Text("Play Game")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: redColor))
                    .padding(.bottom, 5.0)
                    
                    NavigationLink(destination: GameView()) {
                        Text("Leaderboard")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: orangeColor))
                    .padding(.bottom, 5.0)
                    
                    NavigationLink(destination: AddChallengeView()) {
                        Text("Upload New")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: orangeColor))
                    .padding(.bottom, 5.0)
                    
                    Spacer().frame(height: 150)
                    
                    NavigationLink(destination: LoginView()) {
                        Text("Log In").bold().textCase(.uppercase)
                            .foregroundColor(.white)
                    }
                    .padding(.bottom, 1.0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                NavigationLink(destination: GameView() ){
                    VStack {
                        HStack {
                            Spacer()
                            ProfileSettingsImage(image: Image("emoemoji"))
                                .padding(.top, 10.0)
                                .padding(.trailing, 20)
                        }
                        Spacer()
                    }
                }
               
            }
        }
    }
}

struct UIGameButton: ButtonStyle {
    
    let backgroundColor: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(width: 250, height: 45)
            .background(backgroundColor)
            .foregroundColor(.white)
            .cornerRadius(10)
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
            .textCase(.uppercase)
            .fontWeight(.heavy)
    }
}

#Preview {
    HomeView()
}
