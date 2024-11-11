import SwiftUI

struct ChallengeImageView: View {
    var body: some View {
        Image("emoemoji")
            .resizable()
            .scaledToFill()
            .frame(width: 200, height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .border(Color.black)
            .clipped()
            .shadow(radius: 7)
    }
}

#Preview {
    ChallengeImageView()
}
