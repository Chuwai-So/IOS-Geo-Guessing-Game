import Foundation

class ChallengeService {
    
    let basicURL : String = "https://prj3-2024-ios-09-td0g.onrender.com/"
    
    func getChallenges() async throws -> [Challenge] {
        return try await ChallengeService.getChallenges(urlString: basicURL)
    }
    
    static func getChallenges(urlString: String) async throws -> [Challenge] {
        
        guard let url = URL(string: "\(urlString)challenges") else {
            throw RequestError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse,
              200..<300 ~= response.statusCode else {
            throw RequestError.httpError
        }
        
        let challenges = try JSONDecoder().decode([Challenge].self, from: data)
        
        return challenges
    }
    
}
