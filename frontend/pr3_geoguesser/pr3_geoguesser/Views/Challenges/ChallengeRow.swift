import SwiftUI

struct ChallengeRow: View {
    @State private var challenges: [Challenge] = []
    var challenge: Challenge
    
    var body: some View {
        VStack {
            Text("Pending Challenges")
                .font(.title)
            
            if challenges.isEmpty {
                Text("Loading challenges...")
            } else {
                // Scrollable list of challenges
                List(challenges, id: \.id) { challenge in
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
                    .padding(.vertical, 5) // Adjust padding as needed
                }
                .listStyle(PlainListStyle()) // Optional: removes default list style for a cleaner look
            }
        }
        .onAppear {
            Task {
                await loadChallenges()
                print(challenges)
            }
        }
    }
    
    private func loadChallenges() async {
        do {
            // Fetch challenges and filter for only those that are not approved
            let allChallenges = try await Factory.createChallengeService().getChallenges()
            challenges = allChallenges.filter { !$0.isApproved }
        } catch {
            print("Failed to load challenges: \(error)")
        }
    }
}

#Preview {
    ChallengeRow(challenge: Challenge(id: 1, imageUrl: "Base64EncodedImageString", isApproved: false, latitude: 51.0, longitude: 6.0, userId: 1))
}
