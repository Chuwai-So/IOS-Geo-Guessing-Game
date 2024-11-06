//
//  UserServiceProtocol.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/6/24.
//

import Foundation

protocol UserServiceProtocol {
    func getUsers() async throws -> [User]
}
