import Foundation

class AccessControlManager: ObservableObject {
    @Published var isNotLoggedIn: Bool = false // grants access to the app when logged in
    @Published var isLocked: Bool = false // grants access to admin panels if user is admin
    @Published var currentUser: User? = nil // Initially nil, will be loaded later

    init() {
        Task {
            await loadDummyUser()
        }
    }

    func loadDummyUser() async {
        do {
            let dummyUser = try await Factory.createUserService().getUserById(userId: 4)

            await MainActor.run {
                currentUser = dummyUser
                //print(currentUser!)
            }
        } catch {
            print("Error loading dummy user: \(error)")
        }
    }
}
