//
//  ChallengeServiceProtocol.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/7/24.
//

import Foundation
import UIKit
import MapKit

protocol ChallengeServiceProtocol {
    func getChallenges() async throws -> [Challenge]
    func insertChallenge(userId: Int, longitude: Double, latitude: Double, image: UIImage) async throws -> Challenge
    func deleteChallenge(idToDelete: Int) async throws
    func updateChallenge(challenge: Challenge) async throws -> Challenge
    func getChallengeById(challengeId: Int) async throws -> Challenge
    func translateURL(image: UIImage) throws -> String
}
