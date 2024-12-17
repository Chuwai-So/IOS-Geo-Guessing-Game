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
    @State private var hpScore: Int = 100
    @State private var challengeScore: Int = 0
    @State private var resultCalc = 0.00
    @State private var navigateToHome = false
    
    @State private var challengesArray: [Challenge] = []
    @State private var currentChallenge: Challenge?
    
    let deathMessages = [
        "Player tried to swim in lava.",
        "Player was slain by Zombie.",
        "Player fell from a high place.",
        "Player was blown up by Creeper.",
        "Player suffocated in a wall.",
        "Player was shot by Skeleton.",
        "Player was pricked to death by a cactus.",
        "Player drowned.",
        "Player was killed by magic.",
        "Player hit the ground too hard."
    ]
    
    
    var body: some View {
        ZStack {
            if showChallenge {
                if let challenge = currentChallenge {
                    loadChallengeImage(from: challenge.imageUrl)
                        .resizable()
                        .scaledToFit()
                } else {
                    Text("Loading challenges, please wait...")
                        .font(.system(size: 20))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                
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
            }
            else if showMap {
                ZStack {
                    VenloBorderMapViewWrapper(selectedLocation: $selectedLocation)
                        .edgesIgnoringSafeArea(.all)
                    
                    if showChallengeResult {
                        Color.black.opacity(0.7)
                            .edgesIgnoringSafeArea(.all)
                        VStack {
                            if let challenge = currentChallenge {
                                Text("RESULT: \(String(format: "%.2f", resultCalc))km")
                                    .padding(.bottom, 1)
                                    .font(.system(size: 30))
                                    .foregroundColor(.white)
                                    .bold()
                                
                                Button(action: {
                                    showChallengeResult = false
                                    showMap = false
                                    showChallenge = false
                                    selectedLocation = nil
                                    
                                    if let current = currentChallenge,
                                       let index = challengesArray.firstIndex(where: { $0.id == current.id }) {
                                        challengesArray.remove(at: index)
                                    }
                                    
                                    if !challengesArray.isEmpty {
                                        currentChallenge = challengesArray.randomElement()
                                    } else {
                                        print("No more challenges left!")
                                        currentChallenge = nil
                                    }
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
                    }
                    
                    VStack {
                        Spacer()
                        
                        if showChallengeResult == false {
                            Button(action: {
                                if let challenge = currentChallenge, let selectedLocation = selectedLocation {
                                    
                                    let challengeLatitude = Double(challenge.latitude)
                                    let challengeLongitude = Double(challenge.longitude)
                                    
                                    resultCalc = haversine(lat1: selectedLocation.latitude, lon1: selectedLocation.longitude, lat2: challengeLatitude, lon2: challengeLongitude)
                                    
                                    withAnimation(.easeOut(duration: 1.0)) {
                                        hpScore = hpScore - Int(resultCalc)*10
                                    }
                                }
                                
                                if hpScore > 0 {
                                    challengeScore += 1
                                }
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
            }
            else {
                if(hpScore <= 0) {
                    ZStack {
                        LinearGradient(
                            gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .opacity(1)
                        .edgesIgnoringSafeArea(.all)
                        
                        Color.black.opacity(0.4)
                            .edgesIgnoringSafeArea(.all)
                        
                        VStack {
                            Text("YOU DIED!")
                                .font(.system(size: 60))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            //Text("\(deathMessages.randomElement()!)")
                            //.font(.system(size: 15))
                            //.fontWeight(.bold)
                            //.foregroundColor(.white)
                            //Spacer().frame(height: 25)
                            HStack {
                                Text("SCORE:")
                                    .font(.system(size: 25))
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                Text("\(challengeScore)")
                                    .font(.system(size: 25))
                                    .fontWeight(.bold)
                                    .foregroundColor(ColorsEnum.orangeColor)
                            }
                            Spacer().frame(height: 40)
                            NavigationLink(destination: HomeView(viewModel: viewModel)) {
                                Button(action: {
                                    print("Updating highscore..")
                                    print("Score: \(challengeScore)")
                                    updateHighScore()
                                    navigateToHome = true
                                }) {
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
                }
                else {
                    if(challengesArray.isEmpty) {
                        NavigationLink(destination: HomeView(viewModel: viewModel)) {
                            Text("Loading challenges...")
                                .foregroundColor(.white)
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
                                .frame(width: CGFloat(hpScore) / CGFloat(100) * 145, height: 20)
                        }
                        .padding(.leading, -1)
                        
                        Spacer()
                        if showMap {
                            if !showChallengeResult {
                                Button(action: {
                                    showMap = false
                                    showChallenge = true
                                    selectedLocation = nil
                                }) {
                                    Image(systemName: "photo.fill")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 35, height: 35)
                                        .foregroundColor(.black)
                                }
                            }
                        }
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
        
        .navigationBarBackButtonHidden(true)
        
        NavigationLink(destination: HomeView(viewModel: viewModel), isActive: $navigateToHome) {
                EmptyView()
            }
        
        .onAppear {
            Task {
                await loadChallenges()
                currentChallenge = challengesArray.randomElement()
            }
        }
    }
    
    func updateHighScore() {
        Task {
            do {
                let user = AccessControlManager.globalAccessManager.currentUser
                
                try await Factory.createUserService().updateHighScore(user: user!, score: challengeScore)
                print("High score \(challengeScore) updated successfully for user \(user!.userName)!")
            } catch {
                print("Failed to update high score: \(error)")
            }
        }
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
    
    private func loadChallengeImage(from imageUrl: String) -> Image {
        if let data = Data(base64Encoded: imageUrl),
           let uiImage = UIImage(data: data) {
            return Image(uiImage: uiImage)
        }
        return Image(systemName: "photo")
    }
    
    private func loadChallenges() async {
        print("load challenges...")
        do {
            let allChallenges = try await Factory.createChallengeService().getChallenges()
            challengesArray = allChallenges.filter{$0.isApproved}
            //challengesArray = allChallenges
        } catch {
            print("Failed to load challenges: \(error)")
        }
    }
    
    func haversine(lat1: Double, lon1: Double, lat2: Double, lon2: Double) -> Double {
        // Radius of the Earth in kilometers
        let R = 6371.0
        
        // Convert latitude and longitude from degrees to radians
        let lat1Rad = lat1 * .pi / 180
        let lon1Rad = lon1 * .pi / 180
        let lat2Rad = lat2 * .pi / 180
        let lon2Rad = lon2 * .pi / 180
        
        // Differences in coordinates
        let dLat = lat2Rad - lat1Rad
        let dLon = lon2Rad - lon1Rad
        
        // Haversine formula
        let a = sin(dLat / 2) * sin(dLat / 2) + cos(lat1Rad) * cos(lat2Rad) * sin(dLon / 2) * sin(dLon / 2)
        let c = 2 * atan2(sqrt(a), sqrt(1 - a))
        
        // Distance in kilometers
        let distance = R * c
        
        return distance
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

struct VenloBorderMapViewWrapper: UIViewControllerRepresentable {
    
    @Binding var selectedLocation: CLLocationCoordinate2D?
    typealias UIViewControllerType = VenloBorderMapView
    
    func makeUIViewController(context: Context) -> VenloBorderMapView {
        let viewController = VenloBorderMapView()
        viewController.delegate = context.coordinator  // Set the coordinator as the delegate
        return viewController
    }
    func updateUIViewController(_ uiViewController: VenloBorderMapView, context: Context) {
        // Use this to update the view controller if any properties need updating
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, VenloBorderMapViewDelegate {
        var parent: VenloBorderMapViewWrapper
        
        init(_ parent: VenloBorderMapViewWrapper) {
            self.parent = parent
        }
        
        func didSelectLocation(_ coordinate: CLLocationCoordinate2D) {
            DispatchQueue.main.async {
                self.parent.selectedLocation = coordinate
            }
        }
    }
}

#Preview {
    GameView(viewModel: ProfileViewModel())
}
