import SwiftUI

struct LeaderboardView: View {
    
    @State var items: [User] = []
    @ObservedObject var viewModel: ProfileViewModel
    
    @State var highlightUsername = ""
    @State var loggedUserScore = 0
    
    var body: some View {
        
        VStack {
            Text("Leaderboard")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.top, 40)
                .padding(.bottom, 20)
                .textCase(.uppercase)
            Text("Your Highscore: \(loggedUserScore)")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.top, -20)
            
            Spacer().frame(height: 30)
            
            List {
                ForEach(items.indices, id: \.self) { index in
                    HStack {
                        Text("\(index + 1).")
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                        Text(items[index].userName)
                            .foregroundColor(.white)
                        Spacer()
                        Text("\(items[index].highestScore)")
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background {
                        if items[index].userName == highlightUsername {
                            Color.black.opacity(0.2)
                        } else {
                            Color.clear
                        }
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .listStyle(PlainListStyle())
            
            
            NavigationLink(destination: HomeView(viewModel: viewModel)) {
                Text("Back To Menu")
            }
            .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
            .padding(.bottom, 20)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LinearGradient(
            gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
            startPoint: .top,
            endPoint: .bottom
        )
            .opacity(1)
            .edgesIgnoringSafeArea(.all))
        .navigationBarBackButtonHidden(true)
        .onAppear {
            Task {
                items = try await Factory.createUserService().getUsers()
                items.sort {$0.highestScore > $1.highestScore}
                
                loggedUserScore = AccessControlManager.globalAccessManager.currentUser?.highestScore ?? 0
                highlightUsername = AccessControlManager.globalAccessManager.currentUser?.userName ?? ""
                print("Your highscore: \(loggedUserScore)")
            }
        }
    }
}

#Preview {
    LeaderboardView(viewModel: ProfileViewModel())
}
