
import SwiftUI

struct ProfileSettingsImage: View {
    var uiImage: UIImage?
    var placeholderImage: Image = Image("emoemoji")
    var frameSize: CGFloat = 50
    //@ObservedObject var accessControlManager: AccessControlManager
    
    var body: some View {
        VStack {
            let image = uiImage.map { Image(uiImage: $0) } ?? placeholderImage
            
            image
                .resizable()
                .scaledToFill()
                .frame(width: frameSize, height: frameSize)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.black, lineWidth: 4))
                .shadow(radius: 7)
        }
    }
}

#Preview {
    ProfileSettingsImage().environmentObject(AccessControlManager.globalAccessManager)
}

