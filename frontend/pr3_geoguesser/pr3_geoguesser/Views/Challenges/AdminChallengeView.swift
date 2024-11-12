import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: ProfileViewModel
    var body: some View {
        NavigationView{
        ZStack {
            // Background gradient to match ProfileSettingsView
            LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
                Spacer().frame(height: 20)
                
                // Map view section
                ChallengeMapView()
                
                Spacer().frame(height: 10)
                
                ChallengeImageView()
                
                Spacer().frame(height: 10)
                
                // Details section
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Added by:")
                            .font(.title2)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                        Spacer().frame(width: 60)
                        Text("BigPapa")
                            .font(.title2)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                    }.frame(width: 2000)
                }
                .padding(.horizontal, 90)
                
                Spacer().frame(height: 30)
                
                
                HStack(spacing: 10) {
                    Button(action: {
                        print("Accepted")
                    }) {
                        Text("Accept")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.greenColor)).opacity(0.9)
                    
                    Button(action: {
                        print("Declined")
                    }) {
                        Text("Decline")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor)).opacity(0.9)
                }
                .padding(.bottom, 30)
                .padding(.horizontal, 10)
                
                NavigationLink(destination: HomeView(viewModel: viewModel)) {
                    Text("Back Home").frame(width: 300)
                }
                .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor)).frame(width: 300)
                .padding(.bottom, 30)
            }
        }
    }
}
    struct UIGameButton: ButtonStyle {
        let backgroundColor: Color
        
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .padding()
                .frame(width: 120, height: 40)
                .background(backgroundColor)
                .foregroundColor(.white)
                .cornerRadius(10)
                .scaleEffect(configuration.isPressed ? 1.2 : 1)
                .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
                .textCase(.uppercase)
                .fontWeight(.semibold)
        }
    }
}


#Preview {
    ContentView(viewModel: ProfileViewModel())
}
