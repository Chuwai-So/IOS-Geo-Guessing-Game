//
//  ChallengeServiceTests.swift
//  pr3_geoguesser
//
//  Created by Louis Legére on 07.11.24.
//
import XCTest
import UIKit
@testable import pr3_geoguesser

class ChallengeServiceTests: XCTestCase {
    
    func testGetChallenge() async throws {
        let service = Factory.createChallengeService()
        let uService = Factory.createUserService()
        try await uService.logIn(email: "Peter", password: "1234")
        do {
            let challenges = try await service.getChallenges()
            XCTAssertFalse(challenges.isEmpty, "Challenges cannot be empty")
            }
        catch {
            XCTFail("Something went wrong with getChallenges()")
        }
    }
    
    
    func testInsertChallenge() async throws {
        let service = Factory.createChallengeService()
        let uService = Factory.createUserService()
        try await uService.logIn(email: "Peter", password: "1234")
        let userId = 3
        let longitude = 6.170062
        let latitude = 51.367772
        
        let bundle = Bundle(for: type(of: self))
        
        guard let imageURL = bundle.url(forResource: "test2", withExtension: "HEIC"),
              let image = UIImage(contentsOfFile: imageURL.path) else {
            XCTFail("Image not found in assets")
            return
        }
        
        // Await the async call to insertChallenge
        let challenge = try await service.insertChallenge(userId: userId, longitude: longitude, latitude: latitude, image: image)
        
        // Assert that the challenge was created successfully
        XCTAssertNotNil(challenge)
    }
    
    func testDeleteChallenge() async throws {
        //thats the part for inserting a challenge
        let service = Factory.createChallengeService()
        let uService = Factory.createUserService()
        try await uService.logIn(email: "Peter", password: "1234")
        let userId = 1
        let longitude = 6.170062
        let latitude = 51.367772
        
        let bundle = Bundle(for: type(of: self))
        
        guard let imageURL = bundle.url(forResource: "testImage", withExtension: "HEIC"),
              let image = UIImage(contentsOfFile: imageURL.path) else {
            XCTFail("Image not found in assets")
            return
        }
        
        // Await the async call to insertChallenge
        let challenge = try await service.insertChallenge(userId: userId, longitude: longitude, latitude: latitude, image: image)
        
        guard let id = challenge.id else {
            XCTFail("Challenge not inserted")
            return
        }
        
        //now we delete the just inserted challenge
        try await service.deleteChallenge(idToDelete: id)
        
        let challenges = try await service.getChallenges()
        
        XCTAssertTrue(challenge != challenges.last)
    }
    
    func testUpdateChallenge() async throws {
        let service = Factory.createChallengeService()
        let uService = Factory.createUserService()
        try await uService.logIn(email: "Peter", password: "1234")
        let userId = 1
        let longitude = 6.170062
        let latitude = 51.367772
        
        let bundle = Bundle(for: type(of: self))
        
        guard let imageURL = bundle.url(forResource: "test2", withExtension: "HEIC"),
              let image = UIImage(contentsOfFile: imageURL.path) else {
            XCTFail("Image not found in assets")
            return
        }
        
        // Await the async call to insertChallenge
        let challenge = try await service.insertChallenge(userId: userId, longitude: longitude, latitude: latitude, image: image)
        
        //update challenge
        
        let newChallenge = Challenge(
            id: challenge.id,
            imageUrl: challenge.imageUrl,
            isApproved: true ,
            latitude: challenge.latitude,
            longitude: challenge.longitude,
            userId: challenge.userId
        )
        
        let updatedChallenge = try await service.updateChallenge(challenge: newChallenge)
            
        XCTAssertTrue(updatedChallenge.id == challenge.id && updatedChallenge.imageUrl == challenge.imageUrl && updatedChallenge.latitude == challenge.latitude && updatedChallenge.longitude == challenge.longitude && updatedChallenge.userId == challenge.userId)
        XCTAssertFalse(updatedChallenge.isApproved == challenge.isApproved)
    }
     
        

}
