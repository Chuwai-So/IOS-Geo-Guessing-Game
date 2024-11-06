enum RequestError : Error {
    case invalidURL
    case missingData
    case httpError(statusCode: Int)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .missingData:
            return "Missing data"
        case .httpError(let statusCode):
            return "HTTP error \(statusCode)"
        }
    }
}
