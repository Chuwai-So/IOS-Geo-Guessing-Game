//
//  UserServiceProtocol.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/6/24.
//

import Foundation

protocol UserServiceProtocol {
    func getUsers() async throws -> [User]
    func insertUser(user: User) async throws -> User
    func deleteUser(user: User) async throws 
    func updateUser(user: User) async throws -> User
    func updateHighScore(user: User, score: Int) async throws -> User?
    func getUserById(userId: Int) async throws -> User
    func getUserByEmail(email: String) async throws -> User
    func logIn(email: String, password: String) async throws -> User
    func getCurrentUser() async throws -> User
    func logOut() async throws
}
