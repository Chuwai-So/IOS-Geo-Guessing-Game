
import SwiftUI

@main
struct pr3_geoguesserApp: App {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some Scene {
        WindowGroup {
            HomeView(viewModel: viewModel)
        }
    }   
}
