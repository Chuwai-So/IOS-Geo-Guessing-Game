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
    
    func testInsertChallenge() async throws {
        let service = Factory.createChallengeService()
        let userId = 1
        let longitude = 39.0585
        let latitude = 125.7858
        
        guard let image = UIImage(contentsOfFile: "/Users/hooleeshet/GroupRepPrj3/prj3-2024-ios-09/frontend/pr3_geoguesser/pr3_geoguesser/TestImages/testImage.HEIC") else {
            XCTFail("Image not found in assets")
            return
        }
        
        // Await the async call to insertChallenge
        let challenge = try await service.insertChallenge(userId: userId, longtitude: longitude, latitdue: latitude, image: image)
        
        // Assert that the challenge was created successfully
        XCTAssertNotNil(challenge)
    }

}
