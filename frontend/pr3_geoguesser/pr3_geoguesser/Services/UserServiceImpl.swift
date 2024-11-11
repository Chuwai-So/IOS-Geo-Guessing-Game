import Foundation

class UserServiceImpl : UserServiceProtocol{
    
    let basicURL : String = "https://prj3-2024-ios-09-td0g.onrender.com"
    
    func getUsers() async throws -> [User] {
        
        guard let url = URL(string: "\(basicURL)/users") else {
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
        guard let url = URL(string: "\(basicURL)/users") else {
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
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
        // Decode the response back to a User object (if the API responds with the created user)
        let createdUser = try JSONDecoder().decode(User.self, from: data)
        return createdUser
    }
    
    
    func deleteUser(user: User) async throws -> User {
        guard let url = URL(string: "\(basicURL)/users/\(user.id!)")else{
            throw RequestError.invalidURL
        }
        
        let jsonData = try JSONEncoder().encode(user)
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.httpBody = jsonData
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        let deletedUser  = try JSONDecoder().decode(User.self, from: data)
        return deletedUser
    }
        
        
        func updateUser(user: User) async throws -> User{
            guard let url = URL(string: "\(basicURL)/users/\(user.id!)") else{
                throw RequestError.invalidURL
            }
            
            let jsonData = try JSONEncoder().encode(user)
            var request = URLRequest(url: url)
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpMethod = "PATCH"
            request.httpBody = jsonData
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
            }
            
            guard 200..<300 ~= httpResponse.statusCode else {
                throw RequestError.httpError(statusCode: httpResponse.statusCode)
            }
            
            let createdUser = try JSONDecoder().decode(User.self, from: data)
            return createdUser
        }
        

        
        
    }

