struct Challenge: Decodable {
    var id: Int
    var image_url: String
    var isApproved: Bool
    var latitude: String
    var longitude: String
    var userId: Int
    
}
