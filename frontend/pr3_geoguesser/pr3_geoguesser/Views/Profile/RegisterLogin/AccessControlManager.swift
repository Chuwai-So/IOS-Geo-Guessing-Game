import Foundation

class AccessControlManager: ObservableObject {
    
    // Singleton instance
    static let globalAccessManager = AccessControlManager()

    @Published var isNotLoggedIn: Bool = false // grants access to the app when logged in
    @Published var isLocked: Bool = false // grants access to admin panels if user is admin
    @Published var currentUser: User? = nil // Initially nil, will be loaded later

    // Private initializer to ensure only one instance is created
    private init() {
        Task {
            await loadDummyUser()
        }
    }

    func loadDummyUser() async {
        do {
            let dummyUser = try await Factory.createUserService().getUserById(userId: 93)

            await MainActor.run {
                currentUser = dummyUser
                //print(currentUser!)
            }
        } catch {
            print("Error loading dummy user: \(error)")
        }
    }
}
