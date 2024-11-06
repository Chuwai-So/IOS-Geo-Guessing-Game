import Foundation

class UserServiceImpl : UserServiceProtocol{
    
    let basicURL : String = "https://prj3-2024-ios-09-td0g.onrender.com"
    
    func getUsers() async throws -> [User] {
        return try await UserServiceImpl.getUsers(urlString: basicURL)
    }
    
    static func getUsers(urlString: String) async throws -> [User] {
        
        guard let url = URL(string: "\(urlString)/users") else {
            throw RequestError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let users = try JSONDecoder().decode([User].self, from: data)
        
        return users
    }
    
    func insertUser(user: User) async throws -> User {
        return try await UserServiceImpl.insertUser(user: user, urlString: basicURL)
    }
    
    static func insertUser(user: User, urlString: String) async throws -> User {
        print(urlString)
        print("this happened")
            guard let url = URL(string: "\(urlString)/users") else {
                throw RequestError.invalidURL
            }
        print(url)
        print("this happened1")
            // Prepare JSON data
            let jsonData = try JSONEncoder().encode(user)
        print("this happened2")
            // Configure the request
            var request = URLRequest(url: url)
        print("this happened3")
            request.httpMethod = "POST"
        print("this happened4")
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        print("this happened5")
            request.httpBody = jsonData
        print("this happened6")
            
            // Send the request
            let (data, response) = try await URLSession.shared.data(for: request)
        print("this happened7")
        
            
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        print("this happened8")
            
            // Decode the response back to a User object (if the API responds with the created user)
            let createdUser = try JSONDecoder().decode(User.self, from: data)
        print("this happened9")
            return createdUser
        }
    
}
