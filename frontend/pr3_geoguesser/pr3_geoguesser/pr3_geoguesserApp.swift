
import SwiftUI

@main
struct YourApp: App {
    @StateObject private var accessControlManager = AccessControlManager()
    
    var body: some Scene {
        WindowGroup {
            LoginView()
                .environmentObject(accessControlManager) 
        }
    }
}
