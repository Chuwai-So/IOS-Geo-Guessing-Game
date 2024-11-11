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
    func insertChallenge(userId: Int, longitude: Double, latitude: Double, image: UIImage, polygon: MKPolygon) async throws -> Challenge
    func deleteChallenge(idToDelete: Int) async throws
}
