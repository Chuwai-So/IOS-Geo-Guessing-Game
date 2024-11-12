import SwiftUI

struct ChallengeImageView: View {
    var body: some View {
        Image("Image")
            .resizable()
            .scaledToFill()
            .frame(width: 300, height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 2)
            )
            .shadow(radius: 7)
    }
}

#Preview {
    ChallengeImageView()
}
