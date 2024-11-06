import Foundation

class UserService {
    
    let basicURL : String = "https://prj3-2024-ios-09-td0g.onrender.com"
    
    func getUsers() async throws -> [User] {
        return try await UserService.getUsers(urlString: basicURL)
    }
    
    static func getUsers(urlString: String) async throws -> [User] {
        
        guard let url = URL(string: "\(urlString)/users") else {
            throw RequestError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse,
              200..<300 ~= response.statusCode else {
            throw RequestError.httpError
        }
        
        let users = try JSONDecoder().decode([User].self, from: data)
        
        return users
    }
    
    static func insertUser(user: User, urlString: String) async throws -> User {
            
            guard let url = URL(string: "\(urlString)users") else {
                throw RequestError.invalidURL
            }
            
            // Prepare JSON data
            let jsonData = try JSONEncoder().encode(user)
            
            // Configure the request
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = jsonData
            
            // Send the request
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let response = response as? HTTPURLResponse,
                  200..<300 ~= response.statusCode else {
                throw RequestError.httpError
            }
            
            // Decode the response back to a User object (if the API responds with the created user)
            let createdUser = try JSONDecoder().decode(User.self, from: data)
            
            return createdUser
        }
    
}
