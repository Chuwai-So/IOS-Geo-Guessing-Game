import Foundation

class AccessControlManager: ObservableObject {
    
    // Singleton instance
    static let globalAccessManager = AccessControlManager()

    @Published var isNotLoggedIn: Bool = false // grants access to the app when logged in
    @Published var isLocked: Bool = false // grants access to admin panels if user is admin
    @Published var currentUser: User? = nil // Initially nil, will be loaded later

}
