
import SwiftUI

@main
struct YourApp: App {
    @StateObject private var accessControlManager = AccessControlManager.globalAccessManager
    
    var body: some Scene {
        WindowGroup {
            LoginView()
                .environmentObject(accessControlManager) 
        }
    }
}
