import SwiftUI
import MapKit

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
                    Map(coordinateRegion: $region).edgesIgnoringSafeArea(.all)
                    
                    if showChallengeResult {
                        Color.black.opacity(0.7)
                            .edgesIgnoringSafeArea(.all)
                        
                        Text("RESULT:")
                            .font(.system(size: 40))
                            .padding()
                            .foregroundColor(.white)
                            .textCase(.uppercase)
                            .bold()
                    }
                    
                    VStack {
                        Spacer()
                        Button(action: {
                            showChallengeResult = true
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
        .navigationBarBackButtonHidden(true)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LinearGradient(
            gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
            startPoint: .top,
            endPoint: .bottom
        )
            .opacity(1)
            .edgesIgnoringSafeArea(.all))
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
