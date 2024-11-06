struct User : Decodable, Identifiable {
    var id: Int
    var email: String
    var userName: String
    var password: String
    var highest_score: Int
    var isAdmin: Bool
    var userChallenges: [Challenge] = []
    var pfpUrl: String
}

