import SwiftUI

struct ChallengeRow: View {
    
    @ObservedObject var viewModel: ProfileViewModel
    @ObservedObject var accessControl: AccessControlManager
    
    @State private var challenges: [Challenge] = []
    @State private var isLoading: Bool = true
    
    var body: some View {
        NavigationView {
            if accessControl.isLocked {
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
                            
                            NavigationLink(destination: HomeView(viewModel: viewModel)) {
                                Text("Go to Home")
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
                VStack {
                    Text("Pending Challenges")
                        .font(.title)
                    
                    if isLoading {
                        Text("Loading challenges...")
                    } else if challenges.isEmpty {
                        Text("No challenges available.")
                    } else {
                        // Scrollable list of challenges
                        List(challenges, id: \.id) { challenge in
                            NavigationLink(destination: AdminChallengeView(viewModel: viewModel,
                                                accessControl:accessControl,
                                                challengeId: challenge.id ?? 0)) {
                                HStack {
                                    Text("ID: \(challenge.id ?? 0)")
                                        .font(.subheadline)
                                    
                                    Spacer().frame(width: 200)
                                    
                                    if let imageData = Data(base64Encoded: challenge.imageUrl),
                                       let image = UIImage(data: imageData) {
                                        Image(uiImage: image)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 70, height: 70)
                                    }
                                }
                                .padding(.vertical, 5)
                            }
                        }
                        .listStyle(PlainListStyle())
                    }
                }
                .onAppear {
                    Task {
                        await loadChallenges()
                    }
                }.navigationBarBackButtonHidden(true)
            }
            
        }
    }
    
    private func loadChallenges() async {
        do {
            let allChallenges = try await Factory.createChallengeService().getChallenges()
            challenges = allChallenges.filter { !$0.isApproved }
            isLoading = false
        } catch {
            print("Failed to load challenges: \(error)")
            isLoading = false
        }
    }
}


struct ChallengeRow_Previews: PreviewProvider {
    static var previews: some View {
        ChallengeRow(
            viewModel: ProfileViewModel(),
            accessControl: AccessControlManager()
        )
    }
}
