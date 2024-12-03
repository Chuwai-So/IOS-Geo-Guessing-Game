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
        try await userService.logIn(email: "Peter", password: "1234")
        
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
            email: "veryCoolSuperUniqueNotExistingEmail@gmail.com",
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
        
        try await userService.deleteUser(user: newUser)
    }
    
    func testGetUserById() async throws {
        let userService = Factory.createUserService()
        try await userService.logIn(email: "Peter", password: "1234")
        
        let user = try await userService.getUserById(userId: 3)
        
        XCTAssertNotNil(user, "User ID should not be nil")
    }

  func testDeleteUser() async throws {
      let userService = Factory.createUserService()
      try await userService.logIn(email: "Peter", password: "1234")
      let newUser = User(
          id: nil,
          email: "uishfipqeubfjdsvflibguwe",
          userName: "Chuwei",
          password: "password",
          highestScore: 0,
          isAdmin: false,
          userChallenges: [],
          pfpUrl: ""
      )
          let user = try await userService.insertUser(user: newUser)
          
      try await userService.deleteUser(user: user)
      
      guard let unwrappedUserId = user.id else {
          throw RequestError.missingData
      }
      do{
          let result = try await userService.getUserById(userId: unwrappedUserId)
      } catch RequestError.httpError(statusCode: 404){
          XCTAssertTrue(true)
          return;
      }
      XCTAssertFalse(true)
    }
    
    func testUpdateUser() async throws {
            let userService = Factory.createUserService()
            try await userService.logIn(email: "Peter", password: "1234")
            let newUser = User(
                id: nil,
                email: "uniqueEmail",
                userName: "LouisIsG",
                password: "password",
                highestScore: 0,
                isAdmin: false,
                userChallenges: [],
                pfpUrl: ""
            )
            do {
                var user = try await userService.insertUser(user: newUser)
                user.userName = "updatedUserName"
                print("LOOK HERE1")
                let updatedUser = try await userService.updateUser(user: user)
                print("LOOK HERE")
                XCTAssertNotNil(updatedUser)
                XCTAssertTrue(updatedUser.email == user.email && updatedUser.userName == user.userName && updatedUser.id == user.id)
               }
        }
    
    func testGetUserByEmail() async throws {
        let userService = Factory.createUserService()
        try await userService.logIn(email: "Peter", password: "1234")
        
        let newUser = User(
            id: nil,
            email: "123456emailUsedfor@test.com",
            userName: "Louis",
            password: "password",
            highestScore: 0,
            isAdmin: false,
            userChallenges: [],
            pfpUrl: ""
            )
        
        let user = try await userService.insertUser(user: newUser)
        XCTAssertNotNil(user, "User ID should not be nil")
        //after user got inserted try to find him by email
        
        let foundUser = try await userService.getUserByEmail(email: newUser.email)
        XCTAssertEqual(foundUser.email, user.email, "User email should match")
        guard let userId = user.id else {
            throw RequestError.missingData
        }
        guard let foundUserId = foundUser.id else {
            throw RequestError.missingData
        }
        XCTAssertEqual(userId, foundUserId, "User ids should match")
        
        try await userService.deleteUser(user: user)
    }
    
    
    func testTmp() async throws {
        let userService = Factory.createUserService()
        let user = try await userService.logIn(email: "Peter", password: "1234")
        XCTAssertTrue(user.email == "Peter")
        XCTAssertTrue(user.userName == "Chris Griffen")
    }
    
    func testGetCurrentUser() async throws {
        let userService = Factory.createUserService()
        
        var newUser = User(
            id: nil,
            email: "123456ema2ilUs311s@test.com",
            userName: "Louis",
            password: "password",
            highestScore: 0,
            isAdmin: false,
            userChallenges: [],
            pfpUrl: ""
            )
        
        let user = try await userService.insertUser(user: newUser)
        XCTAssertNotNil(user, "User ID should not be nil")
        
        try await userService.logIn(email: newUser.email, password: newUser.password!)
        
        let foundUser: User = try await userService.getCurrentUser()
        newUser.id = foundUser.id
        newUser.password = nil
        XCTAssertEqual(user, newUser)
        try await userService.deleteUser(user: user)
    }
    
    func testGetCurrentUserNotPossible() async throws {
        let userService = Factory.createUserService()
        
        var newUser = User(
            id: nil,
            email: "123456ema2ilU@test.com",
            userName: "Louis",
            password: "password",
            highestScore: 0,
            isAdmin: false,
            userChallenges: [],
            pfpUrl: ""
            )
        
        let user = try await userService.insertUser(user: newUser)
        XCTAssertNotNil(user, "User ID should not be nil")
        

        do {
            let user = try await userService.getCurrentUser()
            print(user.id)
            //try await userService.logIn(email: newUser.email, password: newUser.password!)
            //try await userService.deleteUser(user: user)
            XCTAssertTrue(false)
        }catch RequestError.httpError(statusCode: 401){
            //try await userService.logIn(email: newUser.email, password: newUser.password!)
            //try await userService.deleteUser(user: user)
            XCTAssertTrue(true)
        }catch {
            //try await userService.logIn(email: newUser.email, password: newUser.password!)
            //try await userService.deleteUser(user: user)
            XCTAssertTrue(false)
        }
    
    }
    
   
}
