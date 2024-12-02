//
//  UserManager.swift
//  pr3_geoguesser
//
//  Created by Felix Görtz on 18.11.24.
//

import Foundation

class AccessControlManager: ObservableObject {
    @Published var isNotLoggedIn: Bool = false // grants access to the app when logged in
    @Published var isLocked: Bool = false // grants access to admin panels if user is admin
    @Published var currentUser: User? = nil
}

