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
        let userId = 1
        let longitude = 39.0585
        let latitude = 125.7858
        
        let bundle = Bundle(for: type(of: self))
        
        guard let imageURL = bundle.url(forResource: "testImage", withExtension: "HEIC"),
              let image = UIImage(contentsOfFile: imageURL.path) else {
            XCTFail("Image not found in assets")
            return
        }
        
        // Await the async call to insertChallenge
        let challenge = try await service.insertChallenge(userId: userId, longtitude: longitude, latitdue: latitude, image: image)
        
        // Assert that the challenge was created successfully
        XCTAssertNotNil(challenge)
    }

}
