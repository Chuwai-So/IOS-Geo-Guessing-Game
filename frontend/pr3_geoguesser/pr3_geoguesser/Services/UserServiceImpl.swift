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
        
        guard let response = response as? HTTPURLResponse,
              200..<300 ~= response.statusCode else {
            throw RequestError.httpError
        }
        
        let users = try JSONDecoder().decode([User].self, from: data)
        
        return users
    }
    
}
