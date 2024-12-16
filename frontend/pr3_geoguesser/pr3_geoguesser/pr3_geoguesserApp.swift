
import SwiftUI

@main
struct YourApp: App {
    @StateObject private var accessControlManager = AccessControlManager.globalAccessManager
    @UIApplicationDelegateAdaptor private var appDelegate: CustomAppDelegate
    
    var body: some Scene {
        WindowGroup {
            LoginView()
                .environmentObject(accessControlManager)
                .onAppear(perform: {
                                    // this makes sure that we are setting the app to the app delegate as soon as the main view appears
                                    appDelegate.app = self
                                })
        }
    }
}
