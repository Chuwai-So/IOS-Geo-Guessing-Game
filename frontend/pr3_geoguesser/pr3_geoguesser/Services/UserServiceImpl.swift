import Foundation
import KeychainAccess

class UserServiceImpl: UserServiceProtocol {
    
    let basicURL: String = "https://prj3-2024-ios-09-2.onrender.com/"
    //let basicURL: String = "http://localhost:3000/"
    var keychain: Keychain
    
    // Proper initializer
    init(keychain: Keychain) {
        self.keychain = keychain  
    }
    
    func getUsers() async throws -> [User] {
        guard let token = try? keychain.get("jwtToken") else{
            throw RequestError.authError
        }
        
        guard let url = URL(string: "\(basicURL)/users") else {
            throw RequestError.invalidURL
        }
        
        var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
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
        guard let url = URL(string: "\(basicURL)/signup") else {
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
    
    func deleteUser(user: User) async throws {
        guard let token = try? keychain.get("jwtToken") else{
            throw RequestError.authError
        }
        
        guard let url = URL(string: "\(basicURL)/users/\(user.id!)")else{
            throw RequestError.invalidURL
        }
        
        let jsonData = try JSONEncoder().encode(user)
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpBody = jsonData
        
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
    }
    
    func updateUser(user: User) async throws -> User{
        
        guard let token = try? keychain.get("jwtToken") else{
            throw RequestError.authError
        }
        // this one checks if there is an actual int and not nil
        guard let userId: Int = user.id else{
            throw RequestError.missingData
        }
        //check the url
        guard let url = URL(string: "\(basicURL)/users/\(userId)") else{
            throw RequestError.invalidURL
        }
        
        //define the url
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpMethod = "PATCH"
        
        //encode the data to patch
        let encoded = try? JSONEncoder().encode(user)
        request.httpBody = encoded
        //Do the request with a DataTask
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
        
        let updatedUser = try await getUserById(userId: userId)
        
        return updatedUser
    }
    
    func getUserById(userId: Int) async throws -> User {
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }

        guard let url = URL(string: "\(basicURL)/users/\(userId)") else {
            throw RequestError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        let user = try JSONDecoder().decode(User.self, from: data)
        return user
    }
    
    func updateHighScore(user: User, score: Int) async throws -> User? {
        
        guard let userId: Int = user.id else{
            throw RequestError.missingData
        }
        
        let oldUser = try await getUserById(userId: userId)
        if (oldUser.highestScore >= score){
            return oldUser
        }
        
        let newUser = User(
            id: oldUser.id,
            email: oldUser.email,
            userName: oldUser.userName,
            password: oldUser.password,
            highestScore: score,
            isAdmin: oldUser.isAdmin,
            userChallenges: oldUser.userChallenges,
            pfpUrl: oldUser.pfpUrl
        )
        
        return try await updateUser(user: newUser)
    }
    
    func getUserByEmail(email: String) async throws -> User {
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }

        guard let url = URL(string: "\(basicURL)/users/email?email=\(email)") else {
            throw RequestError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        let user = try JSONDecoder().decode(User.self, from: data)
        return user
    }

    func logIn(email: String, password: String) async throws -> User {
        // Step 1: Call the login endpoint
        guard let url = URL(string: "\(basicURL)/users/login") else {
            throw RequestError.invalidURL
        }
        
        // Define the login request
        var loginRequest = URLRequest(url: url)
        loginRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        loginRequest.httpMethod = "POST"
        
        // Encode the login credentials
        let credentials = ["email": email, "password": password]
        loginRequest.httpBody = try JSONEncoder().encode(credentials)
        
        // Perform the login request
        let (loginData, loginResponse) = try await URLSession.shared.data(for: loginRequest)
        
        // Check login response status
        guard let loginHttpResponse = loginResponse as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1)
        }
        guard 200..<300 ~= loginHttpResponse.statusCode else {
            throw RequestError.httpError(statusCode: loginHttpResponse.statusCode)
        }
        
        // Decode the login response to extract the token
        let token = try JSONDecoder().decode(LoginResponse.self, from: loginData).token
        try? keychain.set(token, key: "jwtToken")
        
        // Step 2: Call the whoAmI endpoint with the token
        guard let urlWhoAmI = URL(string: "\(basicURL)/whoami") else {
            throw RequestError.invalidURL
        }
        
        // Define the whoAmI request with the Authorization header
        var whoAmIRequest = URLRequest(url: urlWhoAmI)
        whoAmIRequest.setValue("Bearer \(try keychain.get("jwtToken")!)", forHTTPHeaderField: "Authorization")
        whoAmIRequest.httpMethod = "GET"
        
        // Perform the whoAmI request
        let (whoAmIData, whoAmIResponse) = try await URLSession.shared.data(for: whoAmIRequest)
        
        // Check whoAmI response status
        guard let whoAmIHttpResponse = whoAmIResponse as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1)
        }
        guard 200..<300 ~= whoAmIHttpResponse.statusCode else {
            throw RequestError.httpError(statusCode: whoAmIHttpResponse.statusCode)
        }
        
        // Decode the whoAmI response to get the user profile
        let userProfile = try JSONDecoder().decode(UserProfile.self, from: whoAmIData)
        
        // Return the user profile or any relevant User object
        return try await getUserByEmail(email: userProfile.email)
    }

    
    func getCurrentUser() async throws -> User {
        guard let token = try? keychain.get("jwtToken") else{
            throw RequestError.authError
        }
    
        // Call the whoAmI endpoint with the token
        guard let urlWhoAmI = URL(string: "\(basicURL)/whoami") else {
            throw RequestError.invalidURL
        }
        
        // Define the whoAmI request with the Authorization header
        var whoAmIRequest = URLRequest(url: urlWhoAmI)
        
        whoAmIRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        whoAmIRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        whoAmIRequest.httpMethod = "GET"
        
        // Perform the whoAmI request
        let (whoAmIData, whoAmIResponse) = try await URLSession.shared.data(for: whoAmIRequest)
        
        // Check whoAmI response status
        guard let whoAmIHttpResponse = whoAmIResponse as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1)
        }
        guard 200..<300 ~= whoAmIHttpResponse.statusCode else {
            throw RequestError.httpError(statusCode: whoAmIHttpResponse.statusCode)
        }
        
        // Decode the whoAmI response to get the user profile
        let userProfile = try JSONDecoder().decode(UserProfile.self, from: whoAmIData)
        
        //test when render runs
        
        // Return the user profile or any relevant User object
        return try await getUserByEmail(email: userProfile.email)

    }
    
    func logOut() async throws {
        // Remove the jwtToken from KeychainAccess
        do {
            try keychain.remove("jwtToken")
            print("User logged out successfully.")
        } catch let error {
            print("Error removing token from Keychain: \(error)")
            throw RequestError.authError
        }
    }
    
}

