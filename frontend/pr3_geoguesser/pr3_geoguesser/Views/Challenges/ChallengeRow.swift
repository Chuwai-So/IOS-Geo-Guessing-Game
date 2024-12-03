import SwiftUI

struct ChallengeRow: View {
    
    @ObservedObject var viewModel: ProfileViewModel
    @ObservedObject var accessControl: AccessControlManager
    
    @State private var challenges: [Challenge] = []
    @State private var isLoading: Bool = true
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background Gradient
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .edgesIgnoringSafeArea(.all)
                
                if accessControl.isLocked {
                    // Locked Access Screen
                    VStack(spacing: 20) {
                        Spacer().frame(height: 150)
                        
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
                } else {
                    VStack(spacing: 20) {
                        Spacer().frame(height: 20)
                        
                        Text("Pending Challenges")
                            .font(.title)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                        
                        if isLoading {
                            Text("Loading challenges...")
                                .foregroundColor(.white)
                        } else if challenges.isEmpty {
                            Text("No challenges available.")
                                .foregroundColor(.white)
                        } else {
                            // Scrollable list of challenges
                            List(challenges, id: \.id) { challenge in
                                NavigationLink(destination: AdminChallengeView(
                                    viewModel: viewModel,
                                    accessControl: accessControl,
                                    challengeId: challenge.id ?? 0
                                )) {
                                    HStack {
                                        Text("ID: \(challenge.id ?? 0)")
                                            .font(.headline)
                                            .foregroundColor(.black)
                                        
                                        Spacer()
                                        
                                        if let imageData = Data(base64Encoded: challenge.imageUrl),
                                           let image = UIImage(data: imageData) {
                                            Image(uiImage: image)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 55, height: 70)
                                                .clipShape(Rectangle())
                                                .overlay(
                                                    Rectangle()
                                                        .stroke(Color.black, lineWidth: 2)
                                                )
                                        }
                                    }
                                    .padding(.vertical, 5)
                                    .background(Color.clear)
                                    .cornerRadius(10)
                                }.listRowBackground(Color.clear)
                            }
                            .listStyle(PlainListStyle())
                            .frame(maxHeight: .infinity)
                            .background(Color.clear)
                            

                        }
                        
                       // Spacer()
                        
                        // Bottom Button
                        NavigationLink(destination: HomeView(viewModel: viewModel)) {
                            Text("Back Home")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(ColorsEnum.coolWhiteColor)
                                .foregroundColor(.black)
                                .cornerRadius(15)
                                .padding(.horizontal, 20)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .padding(.bottom, 20)
                    }
                }
            }
            .onAppear {
                Task {
                    await loadChallenges()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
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
            accessControl: AccessControlManager.globalAccessManager
        )
    }
}
