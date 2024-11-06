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
}
