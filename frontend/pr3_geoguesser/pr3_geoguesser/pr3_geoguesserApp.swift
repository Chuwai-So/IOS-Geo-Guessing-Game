//
//  pr3_geoguesserApp.swift
//  pr3_geoguesser
//
//  Created by Julian Schatten on 29.10.24.
//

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
