import SwiftUI
import UserNotifications

struct HomeView: View {
    
    @ObservedObject var viewModel: ProfileViewModel
    @EnvironmentObject var accessControl: AccessControlManager
    private let notificationCenter = UNUserNotificationCenter.current()
    
    var body: some View {
        NavigationView {
            if accessControl.isNotLoggedIn {
                VStack {
                    ZStack {
                        LinearGradient(
                            gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .edgesIgnoringSafeArea(.all)
                        
                        VStack(spacing: 20) {
                            Text("Access Denied")
                                .font(.title)
                                .foregroundColor(.red)
                                .padding()
                            
                            NavigationLink(destination: LoginView()) {
                                Text("Go to Log-In")
                                    .bold()
                                    .textCase(.uppercase)
                                    .foregroundColor(.white)
                            }
                            .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                        }
                        .padding()
                    }
                }
            } else {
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
                        
                        Spacer().frame(height: 90)
                        
                        LogoView(image: Image("Image"))
                        
                        Spacer().frame(height: 80)
                        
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
                        
                        Spacer().frame(height: 100)
                        
                        HStack {
                            NavigationLink(destination: ChallengeRow(viewModel: viewModel, accessControl: accessControl)
                                .navigationBarBackButtonHidden(true)) {
                                    Text("Admin").bold().textCase(.uppercase)
                                        .foregroundColor(.white)
                                }
                                .padding(.bottom, 1.0)
                                .padding(.horizontal, 10)
                            
                            NavigationLink(destination: LoginView()) {
                                Button(action: {
                                    accessControl.isNotLoggedIn = true
                                    accessControl.isLocked = true
                                    accessControl.currentUser = nil
                                    Task {
                                        try await Factory.createUserService().logOut()
                                    }
                                }) {
                                    Text("Log Out")
                                        .bold()
                                        .textCase(.uppercase)
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .navigationBarBackButtonHidden(true)
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            viewModel.loadImage()
            requestNotificationAccess()
        }
    }
    
    private func requestNotificationAccess() {
        notificationCenter.getNotificationSettings { settings in
            if settings.authorizationStatus != .authorized {
                Task {
                    do {
                        try await notificationCenter.requestAuthorization(options: [.alert, .badge, .sound])
                    } catch {
                        print("Request authorization error")
                    }
                }
            } else {
                print("Notification access already granted")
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
    HomeView(viewModel: ProfileViewModel())
        .environmentObject(AccessControlManager.globalAccessManager)
}
