import Foundation
import UIKit
import MapKit
import KeychainAccess

class ChallengeServiceImpl : ChallengeServiceProtocol {
    
    let basicURL : String = "https://prj3-2024-ios-09-2.onrender.com/"
    //let basicURL: String = "http://localhost:3000/"
    var keychain : Keychain
    
    init(keychain: Keychain){
        self.keychain = keychain
    }
    
    func getChallenges() async throws -> [Challenge] {
        // Retrieve the JWT token from the keychain
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }

        // Construct the URL for the request
        guard let url = URL(string: "\(basicURL)/challenges") else {
            throw RequestError.invalidURL
        }

        // Create the URLRequest
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        // Perform the network request
        let (data, response) = try await URLSession.shared.data(for: request)

        // Ensure the response is an HTTPURLResponse
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        // Check for successful HTTP status codes (200-299)
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }

        // Decode the response data into an array of Challenge objects
        let challenges = try JSONDecoder().decode([Challenge].self, from: data)

        return challenges
    }

    //todo: Check if the longtitude and latitude is inside venlo. if not -> throw an error
    func insertChallenge(userId: Int, longitude: Double, latitude: Double, image: UIImage) async throws -> Challenge {
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }
        //if location is outside of venlo throw new error
        let coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        let polygon = createCityPolygon()
        if(!isCoordinateInsideCity(coordinate: coordinate, polygon: polygon)){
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
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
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
        guard let data = image.jpegData(compressionQuality: 0.2) else {
            throw RequestError.imageError
        }
        
        // Encode to base64
        let url = data.base64EncodedString()
        return url
    }
    private func isCoordinateInsideCity(coordinate: CLLocationCoordinate2D, polygon: MKPolygon) -> Bool {
           let mapPoint = MKMapPoint(coordinate)
           let polygonRenderer = MKPolygonRenderer(polygon: polygon)
           let point = polygonRenderer.point(for: mapPoint)
           return polygonRenderer.path.contains(point)
       }
    
    func deleteChallenge(idToDelete: Int) async throws{
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }
        let deleteUrl = "\(basicURL)/challenges/\(idToDelete)";
        
        //make sure its a valid url
        guard let url = URL(string: deleteUrl) else {
            throw RequestError.invalidURL
        }
        
        //Define the request
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpMethod = "DELETE"
        
        //do it
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        
    }
    
    func getChallengeById(challengeId: Int) async throws -> Challenge {
        // Retrieve the JWT token from the keychain
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }

        // Construct the URL for the request
        guard let url = URL(string: "\(basicURL)/challenges/\(challengeId)") else {
            throw RequestError.invalidURL
        }

        // Create the URLRequest
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        // Perform the network request
        let (data, response) = try await URLSession.shared.data(for: request)

        // Ensure the response is an HTTPURLResponse
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }

        // Check for successful HTTP status codes (200-299)
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }

        // Decode the response data into a Challenge object
        let challenge = try JSONDecoder().decode(Challenge.self, from: data)
        return challenge
    }

    
    //look back into that to make it more efficient!
    func updateChallenge(challenge: Challenge) async throws -> Challenge {
        guard let token = try? keychain.get("jwtToken") else {
            throw RequestError.authError
        }
        // this one checks if there is an actual int and not nil
        guard let challengeId: Int = challenge.id else{
            throw RequestError.missingData
        }
        //check the url
        guard let url = URL(string: "\(basicURL)/challenges/\(challengeId)") else{
            throw RequestError.invalidURL
        }
        
        //define the url
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpMethod = "PATCH"
        
        //encode the data to patch
        let encoded = try? JSONEncoder().encode(challenge)
        request.httpBody = encoded
        //Do the request with a DataTask
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RequestError.httpError(statusCode: -1) // Default to a value like -1 if casting fails
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw RequestError.httpError(statusCode: httpResponse.statusCode)
        }
        let challenge = try await getChallengeById(challengeId: challengeId)
        
        return challenge
    }
    

    func createCityPolygon() -> MKPolygon {
        let coordinateTuples = [
            (6.107408570520164, 51.35583037476172),
            (6.113074406269419, 51.35112002899584),
            (6.118956772314732, 51.346228870705204),
            (6.119570270452726, 51.3466346087817),
            (6.122637761144631, 51.34469604999481),
            (6.121988174881125, 51.344357920877144),
            (6.124456449965805, 51.34123560934415),
            (6.125908560784751, 51.34066602775823),
            (6.127664601775621, 51.34142546829975),
            (6.13018308791149, 51.33960959601083),
            (6.1303688230162265, 51.33905054246463),
            (6.129997352806754, 51.33905054246463),
            (6.1297778476833, 51.338945059898776),
            (6.127532136335162, 51.336887853096954),
            (6.129372602372939, 51.336655780183264),
            (6.130723403135619, 51.33720431426798),
            (6.130909138240327, 51.33707773006191),
            (6.129981462659657, 51.33615967349277),
            (6.1347929411701045, 51.337575504145065),
            (6.135096991739772, 51.333471651886384),
            (6.1288326634200985, 51.327805903119895),
            (6.129930189040493, 51.32731001134272),
            (6.131787540087657, 51.32644482561534),
            (6.134168326430171, 51.326265455799955),
            (6.1347930835588045, 51.3261177429157),
            (6.136515354529365, 51.32521032899774),
            (6.138374784954152, 51.32423699013498),
            (6.1397424707261905, 51.32397319805253),
            (6.141564112285977, 51.32381828494039),
            (6.143562885633855, 51.32323944406977),
            (6.144196643037105, 51.32326990956102),
            (6.1485354437205615, 51.321228676912426),
            (6.148194189733886, 51.32098494156992),
            (6.159346627637376, 51.315639587386755),
            (6.159492879346715, 51.319631055679736),
            (6.16163790440288, 51.321611426301814),
            (6.162088884767456, 51.32301760565824),
            (6.164233909824645, 51.32560711268383),
            (6.169401470188745, 51.32932356136121),
            (6.169157717341221, 51.33008509152961),
            (6.168475209368921, 51.33081614859259),
            (6.168377708229741, 51.331394893834556),
            (6.168269889210791, 51.33205456357547),
            (6.1684648914891795, 51.33296834383199),
            (6.170951170532021, 51.333181556604984),
            (6.17431495982558, 51.333059720856255),
            (6.178263755953253, 51.33342522713119),
            (6.178253296551958, 51.333248498438394),
            (6.178991164846707, 51.33344945215978),
            (6.178915486047799, 51.33361494279865),
            (6.180315543838333, 51.333934101629154),
            (6.181185850031937, 51.33392228097145),
            (6.183002141220328, 51.33413505234546),
            (6.185316794516126, 51.33462529491692),
            (6.188552063193981, 51.33508629124381),
            (6.189933201284816, 51.33500354865481),
            (6.191106222677121, 51.33494444671396),
            (6.192377147139666, 51.33468510122486),
            (6.193115015434387, 51.33469692168586),
            (6.194212358026931, 51.33488604864945),
            (6.193152854833841, 51.335831671764254),
            (6.191285167733298, 51.338067403100524),
            (6.1898851099427645, 51.339462093570575),
            (6.226367568726431, 51.36034271445703),
            (6.214769353191173, 51.38750642246907),
            (6.216543592710508, 51.38884845928513),
            (6.214500487447538, 51.38968726639783),
            (6.2176205124197566, 51.391559793707984),
            (6.226707233969449, 51.39929858476441),
            (6.226062070932102, 51.399466308360616),
            (6.226760999766981, 51.40030485955114),
            (6.211223302685056, 51.400908594418325),
            (6.205291943674439, 51.399464160920076),
            (6.206943021584152, 51.40547788644932),
            (6.188483232599879, 51.40105329950808),
            (6.180604683975815, 51.399201104643396),
            (6.180377805340584, 51.39900057868741),
            (6.179980767729774, 51.399047761344576),
            (6.179129783758611, 51.398894647700615),
            (6.17822226921902, 51.39859975430866),
            (6.177881951267267, 51.398623345849785),
            (6.171907480553415, 51.39711346267612),
            (6.17084871359117, 51.3960164069218),
            (6.162793166737771, 51.39594420453062),
            (6.161738179253916, 51.39625396514157),
            (6.161076226323132, 51.39621524518017),
            (6.160145355014606, 51.39581513699014),
            (6.141049411847945, 51.39450168486627),
            (6.140011308885391, 51.39926827695021),
            (6.140549175224635, 51.39939611265879),
            (6.137482120502284, 51.41245729236928),
            (6.137289745576851, 51.412479789757555),
            (6.1372536752787425, 51.412667267561346),
            (6.136832855130848, 51.41265976846401),
            (6.13637478287481, 51.41468414083343),
            (6.13566540033878, 51.41443668088701),
            (6.1356744644178605, 51.416664590527006),
            (6.134394249850516, 51.4167197557631),
            (6.133336190548619, 51.41390569757965),
            (6.131220066374254, 51.414655580793664),
            (6.128522356871372, 51.41524496809956),
            (6.125743381390572, 51.416528612217486),
            (6.117224813047666, 51.41408397533412)
        ]
        
        let coordinates = coordinateTuples.map { CLLocationCoordinate2D(latitude: $0.1, longitude: $0.0) }
        return MKPolygon(coordinates: coordinates, count: coordinates.count)
    }


    
  
    
}
