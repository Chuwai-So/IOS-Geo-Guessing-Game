import SwiftUI

struct HomeView: View {
    
    let darkBlueColor = Color(red: 79 / 255, green: 157 / 255, blue: 245 / 255)
    let aquaColor = Color(red: 1 / 255, green: 220 / 255, blue: 222 / 255)
    let purpleColor = Color(red: 107 / 255, green: 134 / 255, blue: 254 / 255)
    let orangeColor = Color(red: 252 / 255, green: 186 / 255, blue: 53 / 255)
    
    var body: some View {
        NavigationView {
            VStack {
                NavigationLink(destination: GameView()) {
                    Text("Play Game")
                }
                .buttonStyle(UIGameButton())
                
                NavigationLink(destination: GameView()) {
                    Text("Leaderboard")
                }
                .buttonStyle(UIGameButton())
                
                NavigationLink(destination: AddChallengeView()) {
                    Text("Upload New")
                }
                .buttonStyle(UIGameButton())
                
        VStack {
            LogoView(image: Image("wopagangnamstyle"))
            Button("Play Game") {
                print("pressed play game button")
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [purpleColor, aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .opacity(1)
                .edgesIgnoringSafeArea(.all)
            )
        }
    }
    
    struct UIGameButton: ButtonStyle {
        
        let orangeColor = Color(red: 252 / 255, green: 186 / 255, blue: 53 / 255)
        
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .padding()
                .frame(width: 250, height: 45)
                .background(orangeColor)
                .foregroundStyle(.white)
                .cornerRadius(10)
                .scaleEffect(configuration.isPressed ? 1.2 : 1)
                .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
                .bold()
                .textCase(.uppercase)
        }
    }
}

#Preview {
    HomeView()
}
