import Foundation
import UIKit
import MapKit

class ChallengeServiceImpl : ChallengeServiceProtocol {
    
    let basicURL : String = "https://prj3-2024-ios-09-td0g.onrender.com"
    
    func getChallenges() async throws -> [Challenge] {
        
        guard let url = URL(string: "\(basicURL)/challenges") else {
            throw RequestError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let challenges = try JSONDecoder().decode([Challenge].self, from: data)
        
        return challenges
    }
    //todo: Check if the longtitude and latitude is inside venlo. if not -> throw an error
    func insertChallenge(userId: Int, longitude: Double, latitude: Double, image: UIImage, polygon: MKPolygon) async throws -> Challenge {
        //if location is outside of venlo throw new error
        let coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        if(isCoordinateInsideCity(coordinate: coordinate, polygon: polygon)){
            throw RequestError.uploadFromOutsideVenlo
        }
        
        
        guard let url = URL(string: "\(basicURL)/challenges") else {
            throw RequestError.invalidURL
        }
        let imageURL = try translateURL(image: image)
        //create challenge object
        let newChallenge = Challenge(id: nil, imageUrl: imageURL, isApproved: false, latitude: latitude, longitude: longitude, userId: userId)
        let jsonData = try JSONEncoder().encode(newChallenge)
        var request = URLRequest(url:url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = jsonData
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let createdChallenge = try JSONDecoder().decode(Challenge.self, from: data)
        return createdChallenge;
    }
    
    func translateURL(image: UIImage) throws -> String {
        // Compress the image to JPEG format with a quality factor (e.g., 0.5)
        guard let data = image.jpegData(compressionQuality: 0.5) else {
            throw RequestError.imageError
        }
        
        // Encode to base64
        let url = data.base64EncodedString()
        print("start")
        print(url)
        print("end")
        return url
    }
    private func isCoordinateInsideCity(coordinate: CLLocationCoordinate2D, polygon: MKPolygon) -> Bool {
           let mapPoint = MKMapPoint(coordinate)
           let polygonRenderer = MKPolygonRenderer(polygon: polygon)
           let point = polygonRenderer.point(for: mapPoint)
           return polygonRenderer.path.contains(point)
       }
    
    func deleteChallenge(idToDelete: Int) async throws{
        let deleteUrl = "\(basicURL)/challenges/\(idToDelete)";
        
        //make sure its a valid url
        guard let url = URL(string: deleteUrl) else {
            throw RequestError.invalidURL
        }
        
        //Define the request
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "DELETE"
        
        //do it
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
    }

    
  
    
}
