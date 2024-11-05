struct User : Codable, Identifiable {
    var id: Int
    var firstname: String
    var lastname: String
    var highscore: Int
    
    var fullName: String {
            return "\(firstname) \(lastname)"
        }
}

