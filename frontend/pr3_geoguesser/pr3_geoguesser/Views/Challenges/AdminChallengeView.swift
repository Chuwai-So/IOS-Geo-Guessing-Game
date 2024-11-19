import SwiftUI

struct AdminChallengeView: View {
    let challengeId: Int
    @State private var challenge: Challenge?
    @State private var isLoading: Bool = true
    @State private var error: String?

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
                            Spacer().frame(width: 60)
                            Text("User ID: \(challenge.userId)")
                                .font(.title2)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 90)
                    
                    Spacer().frame(height: 30)
                    
                    HStack(spacing: 10) {
                        Button(action: {
                           //implement accept button
                        }) {
                            Text("Accept")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.greenColor)).opacity(0.9)
                        
                        Button(action: {
                            //implement decline button
                        }) {
                            Text("Decline")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor)).opacity(0.9)
                    }
                    .padding(.bottom, 30)
                    
                    NavigationLink(destination: ChallengeRow()) {
                        Text("Back to panel").frame(width: 300)
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor)).frame(width: 300)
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
            print("wowowowowowo")
            challenge = try await Factory.createChallengeService().getChallengeById(challengeId: challengeId)
            isLoading = false
            print("id")
            print(challenge?.id )
            print("lat: ")
            print(challenge?.latitude)
            print("long")
            
        } catch {
            print("wiwiwiwiwi")
            self.error = error.localizedDescription
            print(error)
        }
    }
}


#Preview {
    AdminChallengeView(challengeId: 15)
}
