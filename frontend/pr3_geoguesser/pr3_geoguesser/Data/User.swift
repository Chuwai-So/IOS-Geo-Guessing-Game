struct User : Codable, Identifiable {
    var id: Int
    var email: String
    var userName: String
    var password: String
    var highestScore: Int
    var isAdmin: Bool
    var userChallenges: [Challenge] = []
    var pfpUrl: String
    
    enum CodingKeys: String, CodingKey {
           case id
           case email
           case userName = "username"
           case password
           case highestScore = "highest_score"
           case isAdmin = "is_admin"
           case pfpUrl = "profile_pic_url"
       }
}

