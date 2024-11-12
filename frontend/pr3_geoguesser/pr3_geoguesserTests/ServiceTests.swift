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
        let userService = Factory.createUserService()
        
        let newUser = User(
            id: nil,
            email: "userEmail",
            userName: "Louis",
            password: "password",
            highestScore: 0,
            isAdmin: false,
            userChallenges: [],
            pfpUrl: ""
        )
        
        do {
            let user = try await userService.insertUser(user: newUser)
            XCTAssertNotNil(user, "User ID should not be nil")
        }
    }
    
    func testGetUserById() async throws {
        let userService = Factory.createUserService()
        
        let user = try await userService.getUserById(userId: 2)
        
        XCTAssertNotNil(user, "User ID should not be nil")
    }
//
//    func testDeleteUser() async throws {
//        let userService = Factory.createUserService()
//        let newUser = User(
//            id: nil,
//            email: "userEmail",
//            userName: "LouisIsGay",
//            password: "password",
//            highestScore: 0,
//            isAdmin: false,
//            userChallenges: [],
//            pfpUrl: ""
//        )
//        do {
//            let user = try await userService.insertUser(user: newUser)
//            print("This is the the new user id: ")
//            print(user.id)
//            //let deletedUser = try await userService.deleteUser(user: user)
//            print("This is the deleted user id: ")
//          //  print(deletedUser.id)
//            //XCTAssertTrue(deletedUser.id == user.id)
//           } catch {
//            XCTFail("Somthin wrong with deleteUser")
//        }
//    }
    func testUpdateUser() async throws {
            let userService = Factory.createUserService()
            let newUser = User(
                id: nil,
                email: "userEmail",
                userName: "LouisIsG",
                password: "password",
                highestScore: 0,
                isAdmin: false,
                userChallenges: [],
                pfpUrl: ""
            )
            do {
                var user = try await userService.insertUser(user: newUser)
                user.email = "updatedEmail"
                user.userName = "updatedUserName"
                print("LOOK HERE1")
                let updatedUser = try await userService.updateUser(user: user)
                print("LOOK HERE")
                XCTAssertNotNil(updatedUser)
                XCTAssertTrue(updatedUser.email == user.email && updatedUser.userName == user.userName && updatedUser.id == user.id)
               }
        }
}
