import SwiftUI
import MapKit

struct GameView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 51.3704, longitude: 6.1724),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @ObservedObject var viewModel: ProfileViewModel
    @State private var countdown: Int = 3
    @State private var showChallenge: Bool = false
    @State private var showMap: Bool = false
    @State private var showChallengeResult: Bool = false
    @State private var selectedLocation: CLLocationCoordinate2D?
    @State private var hpScore: Int = 70
    
    let challangesArray =
    [Challenge(id: 1, image_url: "", isApproved: true, latitude: "", longitude: "", userId: 1),
     Challenge(id: 2, image_url: "", isApproved: true, latitude: "", longitude: "", userId: 2)]
    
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
                        CustomMapView(region: $region, selectedLocation: $selectedLocation)
                            .edgesIgnoringSafeArea(.all)
                        
                        if showChallengeResult {
                            Color.black.opacity(0.7)
                                .edgesIgnoringSafeArea(.all)
                            VStack {
                                Text("RESULT: 20m")
                                    .padding(.bottom, 1)
                                    .font(.system(size: 40))
                                    .foregroundColor(.white)
                                    .textCase(.uppercase)
                                    .bold()
                                
                                Text("LOCATION: \(selectedLocation?.latitude ?? 0), \(selectedLocation?.longitude ?? 0)")
                                    .padding(.bottom, 20)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white)
                                    .textCase(.uppercase)
                                
                                Button(action: {
                                    showChallengeResult = false
                                    showMap = false
                                    showChallenge = false
                                    selectedLocation = nil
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
                                    Text("Confirm location")
                                        .font(.system(size: 20))
                                        .padding()
                                        .frame(width: 250, height: 50)
                                        .background(selectedLocation != nil ? ColorsEnum.redColor : Color.gray)
                                        .foregroundColor(.white)
                                        .cornerRadius(40)
                                        .textCase(.uppercase)
                                        .bold()
                                }
                                .disabled(selectedLocation == nil)
                                .opacity(selectedLocation == nil ? 0.5 : 1.0)
                                .contentShape(RoundedRectangle(cornerRadius: 40))
                                
                            } else {
                                NavigationLink(destination: HomeView(viewModel: viewModel)) {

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
                //hp-score
                HStack {
                    VStack {
                        HStack {
                            ZStack {
                                Image(systemName: "heart.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 35, height: 35)
                                    .foregroundColor(.black)
                            }
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(.black)
                                    .frame(width: 150, height: 30)
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(.red).opacity(0.3)
                                    .frame(width: 140, height: 20)
                                    .padding(.leading, 5)
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(LinearGradient(
                                        gradient: Gradient(colors: [ColorsEnum.redColor, ColorsEnum.darkRedColor]),
                                        startPoint: .top,
                                        endPoint: .bottom
                                    ))
                                    .padding(.leading, 5)
                                    .frame(width: CGFloat(hpScore) / CGFloat(100) * 150, height: 20)
                            }
                            .padding(.leading, -1)
                        }
                        .padding(20)
                        Spacer()
                    }
                    Spacer()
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

struct CustomMapView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    @Binding var selectedLocation: CLLocationCoordinate2D?
    
    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.setRegion(region, animated: true)
        mapView.pointOfInterestFilter = .excludingAll
        
        let tapGesture = UITapGestureRecognizer(target: context.coordinator, action: #selector(context.coordinator.handleTap))
        mapView.addGestureRecognizer(tapGesture)
        
        return mapView
    }
    
    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.setRegion(region, animated: true)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject {
        var parent: CustomMapView
        
        init(_ parent: CustomMapView) {
            self.parent = parent
        }
        
        @objc func handleTap(gestureRecognizer: UITapGestureRecognizer) {
            let mapView = gestureRecognizer.view as! MKMapView
            let locationInView = gestureRecognizer.location(in: mapView)
            let coordinate = mapView.convert(locationInView, toCoordinateFrom: mapView)
            
            mapView.removeAnnotations(mapView.annotations)
            
            let annotation = MKPointAnnotation()
            annotation.coordinate = coordinate
            mapView.addAnnotation(annotation)
            
            parent.selectedLocation = coordinate
        }
    }
}

#Preview {
    GameView(viewModel: ProfileViewModel())
}
