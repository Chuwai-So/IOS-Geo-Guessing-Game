//
//  Factory.swift
//  pr3_geoguesser
//
//  Created by Chuwai So on 11/6/24.
//
import Foundation
import KeychainAccess
let keychain = Keychain(service: "com.geoguesser.service")

class Factory {
    static func createUserService() -> UserServiceProtocol {
        return UserServiceImpl(keychain: <#T##Keychain#>)
    }
    static func createChallengeService() -> ChallengeServiceProtocol {
        return ChallengeServiceImpl(keychain: <#T##Keychain#>)
    }
}

