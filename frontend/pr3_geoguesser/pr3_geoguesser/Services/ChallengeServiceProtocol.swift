//
//  ChallengeServiceProtocol.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/7/24.
//

import Foundation

protocol ChallengeServiceProtocol {
    func getChallenges() async throws -> [Challenge]
    func insertChallenge (challenge:Challenge) async throws -> Challenge
}
