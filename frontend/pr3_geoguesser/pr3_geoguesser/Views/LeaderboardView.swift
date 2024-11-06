import SwiftUI

struct LeaderboardView: View {
    
    let items = ["Player 1", "Player 2", "Player 3", "Player 4", "Player 5"]
    @ObservedObject var viewModel: ProfileViewModel

    
    var body: some View {
        NavigationView {
            VStack {
                Text("Leaderboard")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top, 40)
                    .padding(.bottom, 20)
                    .textCase(.uppercase)
                Text("Your Highscore: 90")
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
                            Text(items[index])
                                .foregroundColor(.white)
                            Spacer()
                            Text("100")
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color.clear)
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
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    LeaderboardView(viewModel: ProfileViewModel())
}
