struct Challenge: Codable, Equatable {
    var id: Int?
    var imageUrl: String
    var isApproved: Bool
    var latitude: Double
    var longitude: Double
    var userId: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case imageUrl = "image_url"
        case isApproved = "is_approved"
        case latitude
        case longitude
        case userId
       }
    
}
