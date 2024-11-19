import SwiftUI

struct AdminChallengeView: View {
    let challengeId: Int
    @State private var challenge: Challenge?
    @State private var isLoading: Bool = true
    @State private var error: String?
    @State private var addedByUser: User?

    var body: some View {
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
                    
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Added by:")
                                .font(.title2)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer().frame(width: 20)
                            if let user = addedByUser {
                                Text(user.userName)
                                    .font(.title2)
                                    .fontWeight(.heavy)
                                    .foregroundColor(.white)
                            } else {
                                Text("Unknown user")
                                    .font(.title2)
                                    .fontWeight(.heavy)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal, 90)
                    
                    Spacer().frame(height: 30)
                    
                    HStack(spacing: 10) {
                        Button(action: {
                           // Implement accept button
                        }) {
                            Text("Accept")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.greenColor))
                        .opacity(0.9)
                        
                        Button(action: {
                            // Implement decline button
                        }) {
                            Text("Decline")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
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
    
    private func loadChallenge() async {
        do {
            challenge = try await Factory.createChallengeService().getChallengeById(challengeId: challengeId)
            if let userId = challenge?.userId {
                do {
                    addedByUser = try await Factory.createUserService().getUserById(userId: userId)
                } catch let DecodingError.dataCorrupted(context) {
                    print("Data corrupted: \(context.debugDescription)")
                } catch let DecodingError.keyNotFound(key, context) {
                    print("Key '\(key)' not found: \(context.debugDescription)")
                } catch let DecodingError.typeMismatch(type, context) {
                    print("Type mismatch for type '\(type)': \(context.debugDescription)")
                } catch let DecodingError.valueNotFound(value, context) {
                    print("Value '\(value)' not found: \(context.debugDescription)")
                } catch {
                    print("Unknown decoding error: \(error)")
                }
            
                print(addedByUser)

            }
            isLoading = false
        } catch {
            self.error = error.localizedDescription
            isLoading = false
        }
    }
}


#Preview {
    AdminChallengeView(challengeId: 18)
}
