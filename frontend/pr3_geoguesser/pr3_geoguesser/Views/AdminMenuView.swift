import SwiftUI

// Sample model for an application
struct Application {
    let image: UIImage?
    let location: String
}

struct ItemView: View {
    var image: UIImage?
    var location: String
    var onAccept: () -> Void
    var onDeny: () -> Void

    var body: some View {
        VStack {
            // Display the image if available, otherwise show a placeholder as dummy.
            // -> needs to be deleted if real data is available
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .cornerRadius(10)
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .foregroundColor(.gray)
                    .cornerRadius(10)
            }
            
            // Location Text
            Text(location)
                .font(.headline)
                .padding()

            // Accept and Deny Buttons
            HStack {
                Button(action: onAccept) {
                    Text("Accept")
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(5)
                }

                Button(action: onDeny) {
                    Text("Deny")
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(5)
                }
            }
            .padding(.bottom)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
    }
}

struct AdminMenuView: View {
    
    @ObservedObject var viewModel: ProfileViewModel
    
    // Sample data with actual images
    var applications: [Application] = [
        Application(image: UIImage(named: "image1"), location: "New York"),
        Application(image: UIImage(named: "image2"), location: "San Francisco"),
        Application(image: UIImage(named: "image3"), location: "Los Angeles")
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                // Gradient Background
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .opacity(1)
                .edgesIgnoringSafeArea(.all)
                
                // Content
                ScrollView {
                    VStack(spacing: 20) {
                        // Button at the top to navigate to NewView
                        NavigationLink(destination: AdminAddChallengeView()) {
                            Text("Add Challenge")
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                        .padding(.top)
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                        
                        NavigationLink(destination: HomeView(viewModel: viewModel)) {
                            Text("Home")
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                        
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                        
                        if applications.isEmpty {
                            Text("No applications at the moment")
                                .font(.headline)
                                .padding()
                                .foregroundColor(.gray)
                        } else {
                            ForEach(applications.indices, id: \.self) { index in
                                ItemView(
                                    image: applications[index].image,
                                    location: applications[index].location,
                                    onAccept: {
                                        print("Accepted application for \(applications[index].location)")
                                    },
                                    onDeny: {
                                        print("Denied application for \(applications[index].location)")
                                    }
                                )
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        AdminMenuView(viewModel: ProfileViewModel())
    }
}
