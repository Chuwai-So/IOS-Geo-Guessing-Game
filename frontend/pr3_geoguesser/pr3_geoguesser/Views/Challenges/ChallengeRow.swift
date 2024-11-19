import SwiftUI

struct ChallengeRow: View {
    @State private var challenges: [Challenge] = []
    @State private var isLoading: Bool = true
    
    var body: some View {
        NavigationView {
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
                        NavigationLink(
                            destination: AdminChallengeView(challengeId: challenge.id ?? 0)
                        ) {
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


#Preview {
    ChallengeRow()
}
