import SwiftUI
import Combine

class ProfileViewModel: ObservableObject {
    @Published var profileImage: UIImage? = nil
    
    func loadImage() {
        Task {
            let accessControlManager = AccessControlManager.globalAccessManager
            
            // Wait until we have a valid current user
            while accessControlManager.currentUser == nil {
                try? await Task.sleep(nanoseconds: 100_000_000)
            }
            
            if let userID = accessControlManager.currentUser?.id {
                do {
                    let user = try await Factory.createUserService().getUserById(userId: userID)
                    print("Updating profile picture of: \(user)")
                    
                    // If pfpUrl is non-optional, no need for optional binding
                    let imageUrl = user.pfpUrl
                    let image = convertImage(from: imageUrl)
                    self.profileImage = image
                    
                } catch {
                    print("Failed to load user image: \(error)")
                }
            }
        }
    }
    
    private func convertImage(from imageUrl: String) -> UIImage {
        if let data = Data(base64Encoded: imageUrl), let uiImage = UIImage(data: data) {
            return uiImage
        }
        return UIImage()
    }
}
