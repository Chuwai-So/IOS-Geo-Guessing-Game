//
//  ServiceTests.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/6/24.
//

import XCTest
@testable import pr3_geoguesser

class ServiceTest: XCTestCase {

    func testGetUsers() async throws {
        // Given
        let userService = Factory.createUserService()
        
        // When
        do {
            let users = try await userService.getUsers()
            
            // Then
            XCTAssertFalse(users.isEmpty, "Users array should not be empty")
            
            // Optionally, check properties of the first user
            if let firstUser = users.first {
                XCTAssertNotNil(firstUser.id, "User ID should not be nil")
                XCTAssertNotNil(firstUser.userName, "User name should not be nil")
                // Add more assertions as needed
            }
        } catch {
            XCTFail("getUsers() threw an error: \(error)")
        }
    }
    
    func testInsertUser() async throws {
        
        let newUser = User(
            id: 0,
            email: "userEmail",
            userName: "Louis",
            password: "password",
            highestScore: 0,
            isAdmin: false,
            userChallenges: [],
            pfpUrl: ""
        )
        
        let renderUrl = "https://prj3-2024-ios-09-td0g.onrender.com/"
        
        do {
            let user = try await UserService.insertUser(user: newUser,urlString: renderUrl)
            
            XCTAssertNotNil(user, "User ID should not be nil")
        }
    }
}
