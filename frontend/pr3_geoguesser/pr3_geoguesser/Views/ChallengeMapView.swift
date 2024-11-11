//
//  ChallengeMapView.swift
//  pr3_geoguesser
//
//  Created by Robert Jurczak on 11/11/2024.
//

import SwiftUI
import MapKit

struct ChallengeMapView: View {
    var body: some View {
        Map(initialPosition: .region(location))
    }
    private var location: MKCoordinateRegion {
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 34.011_286, longitude: -116.166_868),
                span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
            )
        }
}

#Preview {
    ChallengeMapView()
}
// Hello a note to my future self - continue with the apple dev tutorial to create a list of challenges
