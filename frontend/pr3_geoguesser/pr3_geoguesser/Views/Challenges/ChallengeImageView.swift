import SwiftUI

struct ChallengeImageView: View {
    var imageUrl: String
    
    var body: some View {
        if let imageData = Data(base64Encoded: imageUrl),
           let image = UIImage(data: imageData) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
                .frame(width: 300, height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                )
                .shadow(radius: 7)
        } else {
            // Placeholder for invalid or missing image
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 300, height: 200)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                )
                .shadow(radius: 7)
                .overlay(
                    Text("No Image")
                        .foregroundColor(.black)
                        .font(.caption)
                )
        }
    }
}

#Preview {
    ChallengeImageView(imageUrl: "Base64EncodedImageString")
}
