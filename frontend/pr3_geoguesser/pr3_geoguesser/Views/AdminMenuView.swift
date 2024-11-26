//import SwiftUI
//
//// Sample model for an application
//struct Application {
//    let image: UIImage?
//    let location: String
//}
//
//struct ItemView: View {
//    var image: UIImage?
//    var location: String
//    var onAccept: () -> Void
//    var onDeny: () -> Void
//
//    var body: some View {
//        VStack {
//            // Display the image if available, otherwise show a placeholder
//            if let image = image {
//                Image(uiImage: image)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 200)
//                    .cornerRadius(10)
//            } else {
//                Image(systemName: "photo")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 200)
//                    .foregroundColor(.gray)
//                    .cornerRadius(10)
//            }
//
//            Text(location)
//                .font(.headline)
//                .padding()
//
//            HStack {
//                Button(action: onAccept) {
//                    Text("Accept")
//                        .padding()
//                        .background(Color.green)
//                        .foregroundColor(.white)
//                        .cornerRadius(5)
//                }
//
//                Button(action: onDeny) {
//                    Text("Deny")
//                        .padding()
//                        .background(Color.red)
//                        .foregroundColor(.white)
//                        .cornerRadius(5)
//                }
//            }
//            .padding(.bottom)
//        }
//        .padding()
//        .background(Color.white)
//        .cornerRadius(10)
//        .shadow(radius: 5)
//    }
//}
//
//struct AdminMenuView: View {
//    @ObservedObject var viewModel: ProfileViewModel
//    @ObservedObject var accessControl: AccessControlManager
//
//    var applications: [Application] = [
//        Application(image: UIImage(named: "image1"), location: "New York"),
//        Application(image: UIImage(named: "image2"), location: "San Francisco"),
//        Application(image: UIImage(named: "image3"), location: "Los Angeles")
//    ]
//
//    var body: some View {
//        NavigationView {
//            if accessControl.isLocked {
//                VStack {
//                    ZStack {
//                        LinearGradient(
//                            gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
//                            startPoint: .top,
//                            endPoint: .bottom
//                        )
//                        .edgesIgnoringSafeArea(.all)
//
//                        VStack(spacing: 20) { 
//                            Text("Access Denied")
//                                .font(.title)
//                                .foregroundColor(.red)
//                                .padding()
//
//                            NavigationLink(destination: HomeView(viewModel: viewModel)) {
//                                Text("Go to Home")
//                                    .bold()
//                                    .textCase(.uppercase)
//                                    .foregroundColor(.white)
//                            }
//                            .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
//                        }
//                        .padding()
//                    }
//                }
//            } else {
//                ZStack {
//                    LinearGradient(
//                        gradient: Gradient(colors: [.purple, .blue]),
//                        startPoint: .top,
//                        endPoint: .bottom
//                    )
//                    .edgesIgnoringSafeArea(.all)
//
//                    ScrollView {
//                        VStack(spacing: 20) {
//                            NavigationLink(destination: Text("Home View")) {
//                                Text("Home")
//                                    .font(.headline)
//                                    .foregroundColor(.white)
//                            }
//                            .buttonStyle(PlainButtonStyle())
//                            .padding()
//                            .background(Color.orange)
//                            .cornerRadius(10)
//
//                            if applications.isEmpty {
//                                Text("No applications at the moment")
//                                    .font(.headline)
//                                    .padding()
//                                    .foregroundColor(.gray)
//                            } else {
//                                ForEach(applications.indices, id: \.self) { index in
//                                    ItemView(
//                                        image: applications[index].image,
//                                        location: applications[index].location,
//                                        onAccept: {
//                                            print("Accepted application for \(applications[index].location)")
//                                        },
//                                        onDeny: {
//                                            print("Denied application for \(applications[index].location)")
//                                        }
//                                    )
//                                }
//                            }
//                        }
//                        .padding()
//                    }
//                }
//                .navigationBarBackButtonHidden(true)
//            }
//        }
//    }
//}
//
//// Preview for testing
//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        AdminMenuView(viewModel: ProfileViewModel(), accessControl: AccessControlManager())
//    }
//}
