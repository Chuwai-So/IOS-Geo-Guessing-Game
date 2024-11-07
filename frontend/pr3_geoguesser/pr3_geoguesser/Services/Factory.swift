//
//  Factory.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/6/24.
//
import Foundation

class Factory {
    static func createUserService() -> UserServiceProtocol {
        return UserServiceImpl()
    }
    static func createChallengeService() -> ChallengeServiceProtocol {
        return ChallengeServiceImpl()
    }
}

