import SwiftUI
import MapKit

struct ChallengeMapView: View {
    var latitude: Double
    var longitude: Double
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black, lineWidth: 4)
                .background(RoundedRectangle(cornerRadius: 20).fill(Color.white))
                .frame(width: 300, height: 200)
                .shadow(radius: 7)
            
            Map(coordinateRegion: .constant(location), annotationItems: [Location(id: UUID(), coordinate: locationCenter)]) { location in
                MapPin(coordinate: location.coordinate, tint: .red)
            }
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .frame(width: 300, height: 200)
            .padding(4)
        }
    }
    
    private var location: MKCoordinateRegion {
        MKCoordinateRegion(
            center: locationCenter,
            span: MKCoordinateSpan(latitudeDelta: 0.0025, longitudeDelta: 0.0025)
        )
    }
    
    private var locationCenter: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    struct Location: Identifiable {
        let id: UUID
        let coordinate: CLLocationCoordinate2D
    }
}

#Preview {
    ChallengeMapView(latitude: 34.011_286, longitude: -116.166_868)
}
