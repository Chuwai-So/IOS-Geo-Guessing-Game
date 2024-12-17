import SwiftUI

struct AdminChallengeView: View {
    @ObservedObject var viewModel: ProfileViewModel
    @ObservedObject var accessControl: AccessControlManager
    
    let challengeId: Int
    @State private var challenge: Challenge?
    @State private var isLoading: Bool = true
    @State private var error: String?
    @State private var addedByUser: User?
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var navigateToChallengeRow: Bool = false
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .edgesIgnoringSafeArea(.all)
                
                if isLoading {
                    Text("Loading challenge details...")
                        .foregroundColor(.white)
                } else if let error = error {
                    Text("Error: \(error)")
                        .foregroundColor(.red)
                } else if let challenge = challenge {
                    VStack(spacing: 20) {
                        Spacer().frame(height: 20)
                        
                        ChallengeMapView(latitude: challenge.latitude, longitude: challenge.longitude)
                        Spacer().frame(height: 10)
                        
                        ChallengeImageView(imageUrl: challenge.imageUrl)
                        
                        HStack {
                            Text("Added by:")
                                .font(.title3)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer().frame(width: 20)

                            if let user = addedByUser {
                                Text(user.userName)
                                    .font(.title3)
                                    .fontWeight(.heavy)
                                    .foregroundColor(.white)
                            } else {
                                Text("Fetching user...")
                                    .font(.title3)
                                    .fontWeight(.heavy)
                                    .foregroundColor(.white)
                                    .onAppear {
                                        Task {
                                            do {
                                                addedByUser = try await getUser(for: challenge.userId)
                                            } catch {
                                                print("Failed to fetch user: \(error.localizedDescription)")
                                            }
                                        }
                                    }
                            }
                        }
                       
                      //  Spacer().frame(height: 0)
                        HStack(spacing: 20) {
                            Button(action: {
                                Task {
                                    await handleAcceptChallenge()
                                    navigateToChallengeRow = true
                                }
                            }) {
                                Text("Accept")
                            }
                            .buttonStyle(UIGameButton2(backgroundColor: ColorsEnum.greenColor))
                            .opacity(0.9)
                            
                            Button(action: {
                                Task {
                                    await handleDeclineChallenge()
                                }
                            }) {
                                Text("Decline")
                            }
                            .buttonStyle(UIGameButton2(backgroundColor: ColorsEnum.redColor))
                            .opacity(0.9)
                        }
                        .padding(.bottom, 30)
                        // TODO fix it
                        NavigationLink(destination: ChallengeRow(viewModel: viewModel, accessControl: accessControl), isActive: $navigateToChallengeRow) {
                            EmptyView()
                        }
                        .hidden()
                    }
                }
            }
            .onAppear {
                Task {
                    await loadChallenge()
                }
            }
            .alert(alertTitle, isPresented: $showAlert) {
                Button("OK") {
                    if alertTitle == "Challenge Accepted" || alertTitle == "Challenge Declined" {
                        navigateToChallengeRow = true
                    }
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private func loadChallenge() async {
        do {
            challenge = try await Factory.createChallengeService().getChallengeById(challengeId: challengeId)
            isLoading = false
        } catch {
            self.error = error.localizedDescription
            isLoading = false
        }
    }
    
    private func getUser(for userId: Int) async throws -> User {
        do {
            print("Fetching user with ID: \(userId)")
            let user = try await Factory.createUserService().getUserById(userId: userId)
            print("Fetched User: \(user)")
            return user
        } catch {
            print("Error fetching user with ID \(userId): \(error.localizedDescription)")
            throw error
        }
    }

    private func handleAcceptChallenge() async {
        do {
            guard let challengeId = challenge?.id else { return }
            try await approveChallenge(challengeId: challengeId)
            alertTitle = "Challenge Approved"
            showAlert = true
        } catch {
            print("Failed to approve challenge: \(error.localizedDescription)")
            self.error = "Failed to approve the challenge."
        }
    }
    
    private func handleDeclineChallenge() async {
        do {
            guard let challengeId = challenge?.id else { return }
            try await Factory.createChallengeService().deleteChallenge(idToDelete: challengeId)
            alertTitle = "Challenge Declined"
            showAlert = true
        } catch {
            print("Failed to decline challenge: \(error.localizedDescription)")
            self.error = "Failed to decline the challenge."
        }
    }
}

struct UIGameButton2: ButtonStyle {
    let backgroundColor: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(width: 150, height: 45)
            .background(backgroundColor)
            .foregroundColor(.white)
            .cornerRadius(10)
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
            .textCase(.uppercase)
            .fontWeight(.heavy)
    }
}

func approveChallenge(challengeId: Int) async throws -> Challenge {
    var challenge = try await Factory.createChallengeService()
        .getChallengeById(challengeId: challengeId)
    challenge.isApproved = true
    let updatedChallenge = try await Factory.createChallengeService().updateChallenge(challenge: challenge)
    print("Challenge approved.")
    return updatedChallenge
}

struct AdminChallengeView_Previews: PreviewProvider {
    static var previews: some View {
        AdminChallengeView(
            viewModel: ProfileViewModel(),
            accessControl: AccessControlManager.globalAccessManager,
            challengeId: 1
        )
    }
}
