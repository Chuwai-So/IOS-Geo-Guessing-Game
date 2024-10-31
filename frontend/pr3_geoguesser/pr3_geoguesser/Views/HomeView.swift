import SwiftUI

struct HomeView: View {
    
    let darkBlueColor = Color(red: 79 / 255, green: 157 / 255, blue: 245 / 255)
    let aquaColor = Color(red: 1 / 255, green: 220 / 255, blue: 222 / 255)
    let purpleColor = Color(red: 107 / 255, green: 134 / 255, blue: 254 / 255)
    let orangeColor = Color(red: 252 / 255, green: 186 / 255, blue: 53 / 255)
    let redColor = Color(red: 255 / 255, green: 107 / 255, blue: 89 / 255)
    
    var body: some View {
        NavigationView {
            VStack {
                Spacer().frame(width: 20, height: 250)
                
                LogoView(image: Image("wopagangnamstyle"))
                
                Spacer().frame(width: 20, height: 100)
                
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
                
                Spacer()
                
                NavigationLink(destination: LoginView()) {
                    Text("Log In").bold().textCase(.uppercase)
                        .foregroundColor(.white)
                }
                .padding(.bottom, 20.0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [purpleColor, aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .opacity(1)
            )
            .edgesIgnoringSafeArea(.all)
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
