import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: ProfileViewModel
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
                
                VStack {
                    HStack {
                        Spacer()
                        NavigationLink(destination: ProfileSettingsView(viewModel: viewModel)) {
                            
                            ProfileSettingsImage(uiImage: viewModel.profileImage)
                                .frame(height: 30)
                                .padding(.top, 10.0)
                                .padding(.trailing, 20)
                        }
                    }
                    
                    
                    Spacer().frame(height: 50)
                    
                    LogoView(image: Image("Image")).scaleEffect(1)
                    
                    Spacer().frame(height: 100)
                    
                    NavigationLink(destination: GameView(viewModel: viewModel)) {
                        Text("Play Game")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
                    .padding(.bottom, 5.0)
                    
                    NavigationLink(destination: LeaderboardView(viewModel: viewModel)) {
                        Text("Leaderboard")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.bottom, 5.0)
                    
                    NavigationLink(destination: AddChallengeView(viewModel: viewModel)) {
                        Text("Upload New")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.bottom, 5.0)
                    
                    Spacer().frame(height: 150)
                    HStack {
                        
                        
                        NavigationLink(destination: LoginView()) {
                            Text("Log In").bold().textCase(.uppercase)
                                .foregroundColor(.white)
                        }
                        .padding(.bottom, 1.0)
                        .padding(.horizontal , 10)
                        
                        NavigationLink(destination: AdminMenuView(viewModel: viewModel)) {
                            Text("Admin").bold().textCase(.uppercase)
                                .foregroundColor(.white)
                        }
                        .padding(.bottom, 1.0)
                        .padding(.horizontal , 10)
                        
                        NavigationLink(destination: LoginView()) {
                            Text("Log Out").bold().textCase(.uppercase)
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            } .navigationBarBackButtonHidden(true)
            
        }
        .navigationBarBackButtonHidden(true)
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
    HomeView(viewModel: ProfileViewModel())
}
