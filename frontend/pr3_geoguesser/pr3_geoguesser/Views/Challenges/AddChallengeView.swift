import SwiftUI
import ImageIO
import AVFoundation
import CoreLocation

// Image picker struct (updated to include location handling)
struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .camera
    @Binding var selectedImage: UIImage
    @Binding var buttonText: String
    var onLocationCaptured: (CLLocation?) -> Void

    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.allowsEditing = false
        imagePicker.sourceType = sourceType
        imagePicker.delegate = context.coordinator
        return imagePicker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePicker>) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        var parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
                parent.selectedImage = image
                parent.buttonText = "Retake Photo"
                
                // Capture location before the photo is taken
                let location = LocationManager.shared.currentLocation
                parent.onLocationCaptured(location) // Send the captured location back
                if let location = location {
                    print("Photo taken at location: \(location.coordinate.latitude), \(location.coordinate.longitude)") //print location to terminal
                } else {
                    print("Location not available") //print no location found to terminal
                }
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

extension UIImage {
    var isEmpty: Bool {
        return self.size.width == 0 && self.size.height == 0 //check if picture isn´t empty
    }
}

class LocationManager: NSObject, CLLocationManagerDelegate {// Class following Singleton pattern to identifiy location with .currentLocation
    static let shared = LocationManager() // ensures singleton pattern is followed
    private let locationManager = CLLocationManager() //access location
    var currentLocation: CLLocation? //store location

    override init() { //start
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization() //request location access from user
        locationManager.startUpdatingLocation() //access location
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) { //locations = array of locations
        currentLocation = locations.last // saves most recent location as current location
    }
}



struct AddChallengeView: View {
    @State private var image = UIImage()
    @State private var showSheetCamera = false
    @State private var buttonText: String = "Take Photo"
    @State private var showSaveButton: Bool = false
    @State private var showAlert = false
    @State private var location: CLLocation?
    @State private var navigateToNextView = false
    @ObservedObject var viewModel: ProfileViewModel

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea() //cover whole screen
            
            VStack(spacing: 20) {
                Image(uiImage: self.image)
                    .resizable()
                    .scaledToFit()
                    .padding()
                
                Button(action: {
                    requestCameraAccess { granted in
                        if granted {
                            // Capture the current location before opening the camera
                            let currentLocation = LocationManager.shared.currentLocation
                            if currentLocation != nil {
                                location = currentLocation
                                showSheetCamera = true
                            } else {
                                print("Waiting for location to be available.")
                            }
                        } else {
                            showAlert = true
                        }
                    }
                }) {
                    Text(buttonText)
                }
                .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                .padding(.horizontal, 20)
                
                if !image.isEmpty {
                    Button(action: {
                        Task {
                            if let location = location {
                                let lon = location.coordinate.longitude
                                let lat = location.coordinate.latitude
                                
                                do {
                              
                                    let _ = try await Factory.createChallengeService().insertChallenge(userId:       AccessControlManager.globalAccessManager.currentUser?.id ?? 1, longitude: lon, latitude: lat, image: image)
                                    // let _ => placeholder -> does not store method result, because only execution is desired
                                    // await => wait until async call is completed and only then continue task
                                    print("Photo saved successfully.")
                                    navigateToNextView = true
                                } catch {
                                    print("Error saving photo: \(error)")
                                }
                            } else {
                                print("No location available to save with the photo.")
                            }
                        }
                    }) {
                        Text("Save Photo")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    .padding(.horizontal, 20)
                    .background(
                        NavigationLink(destination: ChallengeRequestView(viewModel: viewModel)
                            .navigationBarBackButtonHidden(true),
                                       isActive: $navigateToNextView) { //trigger navigation when navigateToNextView = true
                            EmptyView() // make nav trigger invisible instead of a UI-elemnt like a button
                        }
                    )
                }
                
                NavigationLink(destination: HomeView(viewModel: viewModel).navigationBarBackButtonHidden(true)) {
                    Text("Home")
                        .font(.headline)
                        .foregroundColor(.white)
                }
                .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
            }
            .padding(.horizontal, 20)
        }
        .sheet(isPresented: $showSheetCamera) {
            ImagePicker(sourceType: .camera, selectedImage: self.$image, buttonText: self.$buttonText) { location in
                self.location = location
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Camera Access Denied"),
                  message: Text("Please enable camera access in Settings."),
                  primaryButton: .default(Text("Settings")) {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                  },
                  secondaryButton: .cancel())
            
        }
        .navigationBarBackButtonHidden(true)
    }
}

func requestCameraAccess(completion: @escaping (Bool) -> Void) { //closure
    // @escaping indicates that the closure will be called after function has returned -> allowing asynchronous execution
    switch AVCaptureDevice.authorizationStatus(for: .video) { //checks different enum values of authorizationStatus
    case .authorized:
        completion(true) //return true
    case .notDetermined:
        AVCaptureDevice.requestAccess(for: .video) { granted in
            completion(granted) //return true after access granted
        }
    default:
        completion(false)
    }
}
