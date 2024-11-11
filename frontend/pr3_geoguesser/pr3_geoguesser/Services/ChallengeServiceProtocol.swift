//
//  ChallengeServiceProtocol.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/7/24.
//

import Foundation
import UIKit

protocol ChallengeServiceProtocol {
    func getChallenges() async throws -> [Challenge]
    func insertChallenge (userId: Int, longtitude: Double, latitdue: Double, image: UIImage) async throws -> Challenge
    func deleteChallenge(idToDelete: Int) async throws
}
