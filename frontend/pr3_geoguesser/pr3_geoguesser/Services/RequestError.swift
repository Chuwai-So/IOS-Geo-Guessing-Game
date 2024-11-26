enum RequestError : Error {
    case invalidURL
    case missingData
    case httpError(statusCode: Int)
    case imageError
    case uploadFromOutsideVenlo
    case authError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .missingData:
            return "Missing data"
        case .httpError(let statusCode):
            return "HTTP error \(statusCode)"
        case .imageError:
            return "image cant be translated"
        case .uploadFromOutsideVenlo:
            return "images cant be uploaded from outside Venlo"
        case .authError:
            return "user not logged in"
        }
    }
}
