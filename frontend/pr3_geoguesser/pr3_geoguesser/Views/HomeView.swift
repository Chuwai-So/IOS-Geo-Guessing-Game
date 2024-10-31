import SwiftUI

struct HomeView: View {
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .opacity(1)
                .edgesIgnoringSafeArea(.all)
                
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
                
                VStack {
                    Spacer().frame(height: 150)
                    
                    LogoView(image: Image("wopagangnamstyle"))
                    
                    Spacer().frame(height: 100)
                    
                    NavigationLink(destination: GameView()) {
                        Text("Play Game")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
                    .padding(.bottom, 5.0)
                    
                    NavigationLink(destination: GameView()) {
                        Text("Leaderboard")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.bottom, 5.0)
                    
                    NavigationLink(destination: AddChallengeView()) {
                        Text("Upload New")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.bottom, 5.0)
                    
                    Spacer().frame(height: 150)
                    
                    NavigationLink(destination: LoginView()) {
                        Text("Log In").bold().textCase(.uppercase)
                            .foregroundColor(.white)
                    }
                    .padding(.bottom, 1.0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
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
