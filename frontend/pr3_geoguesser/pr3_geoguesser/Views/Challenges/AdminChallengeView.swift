import SwiftUI

struct AdminChallengeView: View {
    let challengeId: Int
    @State private var challenge: Challenge?
    @State private var isLoading: Bool = true
    @State private var error: String?
    @State private var addedByUser: User?
    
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

                        Spacer().frame(height: 0)
                        HStack(spacing: 20) {
                            Button(action: {
                                Task {
                                            do {
                                                guard let challengeId = challenge.id else { return }
                                                let updatedChallenge = try await approveChallenge(challengeId: challengeId)
                                                print("Challenge approved: \(updatedChallenge)")
                                            } catch {
                                                print("Failed to approve challenge: \(error.localizedDescription)")
                                            }
                                        }
                            }) {
                                Text("Accept")
                            }
                            .buttonStyle(UIGameButton2(backgroundColor: ColorsEnum.greenColor))
                            .opacity(0.9)
                            
                            Button(action: {
                                // Implement decline button
                            }) {
                                Text("Decline")
                            }
                            .buttonStyle(UIGameButton2(backgroundColor: ColorsEnum.redColor))
                            .opacity(0.9)
                        }
                        .padding(.bottom, 30)
                        
                        NavigationLink(destination: ChallengeRow()) {
                            Text("Back to panel")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor))
                        .frame(width: 300)
                        .padding(.bottom, 30)
                    }
                }
            }
            .onAppear {
                Task {
                    await loadChallenge()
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
        print("hahaa")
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
        // Step 1: Retrieve the challenge by its ID
    var challenge = try await Factory.createChallengeService()
        .getChallengeById(challengeId: challengeId)
        
        // Step 2: Update the isApproved property
        challenge.isApproved = true
        
        // Step 3: Update the challenge using the updateChallenge method
        let updatedChallenge = try await
        Factory.createChallengeService()
        .updateChallenge(challenge: challenge)
        
    let alert = await UIAlertController(title: "Success!", message: "Challenge accepted successfully", preferredStyle: .alert)
    await alert.addAction(UIAlertAction(title: "Back to home", style: .default, handler: nil))
    await alert.addAction(UIAlertAction(title: "Back to challenges", style: .default, handler: nil))

//continue the mf alert guy bruh
    print("doopa")
        return updatedChallenge
    
    }


#Preview {
    AdminChallengeView(challengeId: 18)
}


// continue with GPT tytuł to swift try catch block
