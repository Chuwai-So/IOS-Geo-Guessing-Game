import Foundation

class ChallengeServiceImpl : ChallengeServiceProtocol {
    
    let basicURL : String = "https://prj3-2024-ios-09-td0g.onrender.com/"
    
    func getChallenges() async throws -> [Challenge] {
        return try await ChallengeServiceImpl.getChallenges(urlString: basicURL)
    }
    
    static func getChallenges(urlString: String) async throws -> [Challenge] {
        
        guard let url = URL(string: "\(urlString)challenges") else {
            throw RequestError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let challenges = try JSONDecoder().decode([Challenge].self, from: data)
        
        return challenges
    }
    
    func insertChallenge(challenge: Challenge) async throws -> Challenge {
        return try await ChallengeServiceImpl.insertChallenge(urlString: basicURL, challenge: challenge)
    }
    
    static func insertChallenge(urlString: String,  challenge: Challenge) async throws -> Challenge {
        return challenge
    }
    
}
