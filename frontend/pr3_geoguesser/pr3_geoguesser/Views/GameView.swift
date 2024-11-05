import SwiftUI
import MapKit

struct CustomMapView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        
        mapView.setRegion(region, animated: true)
        mapView.pointOfInterestFilter = .excludingAll

        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.setRegion(region, animated: true)
    }
}

struct GameView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 51.3704, longitude: 6.1724),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    @State private var countdown: Int = 3
    @State private var showChallenge: Bool = false
    @State private var showMap: Bool = false
    @State private var showChallengeResult: Bool = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if showChallenge {
                    Image("dummy-image").resizable().scaledToFit()
                    
                    VStack {
                        Spacer()
                        HStack {
                            Button(action: {
                                showChallenge = false
                                showMap = true
                            }) {
                                Label("Make Guess", systemImage: "mappin")
                                    .font(.system(size: 20))
                                    .padding()
                                    .frame(width: 200, height: 70)
                                    .background(ColorsEnum.orangeColor)
                                    .foregroundColor(.white)
                                    .cornerRadius(40)
                                    .textCase(.uppercase)
                                    .bold()
                            }
                        }
                    }
                } else if showMap {
                    ZStack {
                        CustomMapView(region: $region).edgesIgnoringSafeArea(.all)
                        
                        if showChallengeResult {
                            Color.black.opacity(0.7)
                                .edgesIgnoringSafeArea(.all)
                            VStack {
                                Text("RESULT: 20m")
                                    .font(.system(size: 40))
                                    .padding()
                                    .foregroundColor(.white)
                                    .textCase(.uppercase)
                                    .bold()
                                
                                Button(action: {
                                    showChallengeResult = false
                                    showMap = false
                                    showChallenge = false
                                }) {
                                    Text("NEXT CHALLENGE")
                                        .font(.system(size: 15))
                                        .padding()
                                        .background(ColorsEnum.orangeColor)
                                        .foregroundColor(.white)
                                        .cornerRadius(40)
                                        .textCase(.uppercase)
                                        .bold()
                                }
                            }
                        }
                        
                        VStack {
                            Spacer()
                            
                            if showChallengeResult == false {
                                
                                Button(action: {
                                    showChallengeResult = true
                                    countdown = 3
                                }) {
                                    Text("user clicks map")
                                        .font(.system(size: 20))
                                        .padding()
                                        .frame(width: 250, height: 50)
                                        .background(ColorsEnum.redColor)
                                        .foregroundColor(.white)
                                        .cornerRadius(40)
                                        .textCase(.uppercase)
                                        .bold()
                                }
                            } else {
                                NavigationLink(destination: HomeView()) {
                                    Text("LEAVE")
                                        .font(.system(size: 20))
                                        .padding()
                                        .frame(width: 250, height: 50)
                                        .background(ColorsEnum.redColor)
                                        .foregroundColor(.white)
                                        .cornerRadius(40)
                                        .textCase(.uppercase)
                                        .bold()
                                }
                            }
                        }
                    }
                } else {
                    
                    if countdown > 0 {
                        Text("\(countdown)")
                            .font(.system(size: 100))
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .onAppear {
                                startCountdown()
                            }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
                .opacity(1)
                .edgesIgnoringSafeArea(.all))
        }
        .navigationBarBackButtonHidden(true)
    }
    
    func startCountdown() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if countdown > 1 {
                countdown -= 1
            } else {
                timer.invalidate()
                showChallenge = true
            }
        }
    }
}

#Preview {
    GameView()
}
