import SwiftUI
import AVFoundation // Import AVFoundation for camera access
import CoreLocation // Import Core Location for location access

// Image picker struct (now only includes camera access)
struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    @Binding var selectedImage: UIImage
    @Binding var buttonText: String // Binding for the button text
    var onLocationCaptured: (CLLocation?) -> Void // Closure to return the captured location

    // Creates and configures the UIImagePickerController for the camera only
    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.allowsEditing = false
        imagePicker.sourceType = .camera // Ensure only camera is used
        imagePicker.delegate = context.coordinator
        return imagePicker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePicker>) {}

    // Creates a coordinator to handle image picker actions
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        var parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        // Handles the image selection and location capture
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
                parent.selectedImage = image
                parent.buttonText = "Retake Photo" // Update button text once the photo is taken
                
                // Capture the location just before the image is taken
                let location = LocationManager.shared.currentLocation
                parent.onLocationCaptured(location) // Return captured location
                if let location = location {
                    print("Photo taken at location: \(location.coordinate.latitude), \(location.coordinate.longitude)")
                } else {
                    print("Location not available")
                }
            }
            parent.presentationMode.wrappedValue.dismiss() // Dismiss the image picker
        }
    }
}

// UIImage extension to check if the image is empty (not selected)
extension UIImage {
    var isEmpty: Bool {
        return self.size.width == 0 && self.size.height == 0
    }
}

// LocationManager class to handle location updates
class LocationManager: NSObject, CLLocationManagerDelegate {
    static let shared = LocationManager() //singleton needs to be a referenceType (class not struct)
    private let locationManager = CLLocationManager()
    var currentLocation: CLLocation? // Holds the current location

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation() // Begin location updates immediately
    }

    // Updates the current location whenever it's changed
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last // Set the most recent location
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get location: \(error.localizedDescription)")
    }
}

// View to add a new challenge with photo and location
struct AddChallengeView: View {
    @State private var image = UIImage() // Stores the selected image
    @State private var showSheetCamera = false
    @State private var buttonText: String = "Take Photo"
    @State private var showSaveButton: Bool = false
    @State private var showAlert = false
    @State private var location: CLLocation? // Stores the location captured with the photo
    @State private var navigateToNextView = false
    @ObservedObject var viewModel: ProfileViewModel

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea() // Fill the screen with a gradient background
            
            VStack(spacing: 20) {
                Image(uiImage: self.image) // Display the selected image
                    .resizable()
                    .scaledToFit()
                    .padding()
                
                // Button to open the camera and take a photo
                Button(action: {
                    requestCameraAccess { granted in
                        if granted {
                            // Do not wait for location before showing the camera
                            showSheetCamera = true
                        } else {
                            showAlert = true // Show alert if camera access is denied
                        }
                    }
                }) {
                    Text(buttonText) // Button label text
                }
                .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                .padding(.horizontal, 20)
                
                // Save button appears if a photo is selected
                if !image.isEmpty {
                    Button(action: {
                        Task {
                            // Print the location coordinates when saving the photo
                            if let location = location {
                                let lon: Double = location.coordinate.longitude
                                let lat: Double = location.coordinate.latitude
                                
                                // Call service to save the photo with location data
                                do {
                                    let _ = try await Factory.createChallengeService().insertChallenge(userId: 1, longitude: lon, latitude: lat, image: image)
                                    print("Photo saved successfully.")
                                    navigateToNextView = true // Navigate to the next view after saving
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
                                       isActive: $navigateToNextView) {
                            EmptyView()
                        }
                    )
                }
                
                // Home button that takes user back to the main screen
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
            ImagePicker(selectedImage: self.$image, buttonText: self.$buttonText) { location in
                self.location = location // Capture the location when the image is taken
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Camera Access Denied"),
                  message: Text("Please enable camera access in Settings."),
                  primaryButton: .default(Text("Settings")) {
                    // Open app settings when the user taps "Settings"
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                  },
                  secondaryButton: .cancel())
        }
        .navigationBarBackButtonHidden(true)
    }
}

func requestCameraAccess(completion: @escaping (Bool) -> Void) {
    switch AVCaptureDevice.authorizationStatus(for: .video) {
    case .authorized:
        completion(true) // Camera access granted
    case .notDetermined:
        AVCaptureDevice.requestAccess(for: .video) { granted in
            completion(granted) // Camera access granted or denied
        }
    default:
        completion(false) // Camera access denied or restricted
    }
}


