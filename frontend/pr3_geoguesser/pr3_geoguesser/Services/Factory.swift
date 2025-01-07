import Foundation
import KeychainAccess

let keychain = Keychain(service: "com.geoguesser.service")

class Factory {
    
    private static var globalUserService: UserServiceProtocol?
    
    static func createUserService() -> UserServiceProtocol {
        if globalUserService == nil {
            globalUserService = UserServiceImpl(keychain: keychain)
        }
        return globalUserService! //Singleton 
    }
    
    static func createChallengeService() -> ChallengeServiceProtocol {
        return ChallengeServiceImpl(keychain: keychain)
    }
}

