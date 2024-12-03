import SwiftUI
import ImageIO
import Photos
import AVFoundation // Import AVFoundation for camera access
import CoreLocation // Import Core Location for location access

// Image picker struct (updated to include location handling)
struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage
    @Binding var buttonText: String // Binding for the button text
    var onLocationCaptured: (CLLocation?) -> Void // Closure to return the captured location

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
                parent.buttonText = "Retake Photo" // Update the button text when a photo is taken
                
                // Capture the location right before the image is taken
                let location = LocationManager.shared.currentLocation
                parent.onLocationCaptured(location) // Send the captured location back
                if let location = location {
                    print("Photo taken at location: \(location.coordinate.latitude), \(location.coordinate.longitude)")
                } else {
                    print("Location not available")
                }
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

extension UIImage {
    // Computed property to check if the image is empty (not selected)
    var isEmpty: Bool {
        return self.size.width == 0 && self.size.height == 0
    }
}

// LocationManager class to manage location updates
class LocationManager: NSObject, CLLocationManagerDelegate {
    static let shared = LocationManager()
    private let locationManager = CLLocationManager()
    var currentLocation: CLLocation? // Current location

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation() // Start updating location
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last // Get the latest location
    }
}

struct AddChallengeView: View {
    @State private var image = UIImage()
    @State private var showSheetCamera = false
    @State private var buttonText: String = "Take Photo"
    @State private var showSaveButton: Bool = false // State variable to control the save button visibility
    @State private var showAlert = false // State variable for alert when camera access is denied
    @State private var location: CLLocation? // Store the captured location
    @State private var navigateToNextView = false // State variable to control navigation
    @ObservedObject var viewModel: ProfileViewModel

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea() // This will make the background cover the entire screen
            
            VStack(spacing: 20) {
                Image(uiImage: self.image)
                    .resizable()
                    .scaledToFit()
                    .padding()
                
                Button(action: {
                    requestCameraAccess { granted in
                        if granted {
                            // Capture the latest location just before showing the camera
                            let currentLocation = LocationManager.shared.currentLocation
                            if currentLocation != nil {
                                showSheetCamera = true // Open the camera if location is available
                            } else {
                                print("Waiting for location to be available.")
                            }
                        } else {
                            showAlert = true // Show alert if access is denied
                        }
                    }
                }) {
                    Text(buttonText)
                }
                .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                .padding(.horizontal, 20)
                
                // Show the Save Photo button only if an image has been taken
                if !image.isEmpty { // Check if the image is not empty
                    Button(action: {
                        Task{
                        // Print location when saving photo
                        if let location = location {
                            let lon: Double = location.coordinate.longitude;
                            let lat: Double = location.coordinate.latitude;
                        
                            
                            do{
                                let _ = try await Factory.createChallengeService().insertChallenge(userId: 1, longitude: lon, latitude: lat, image: image);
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
                                                           isActive: $navigateToNextView) {
                                                EmptyView()
                                            }
                                        )
                }
                // Home Button with Back Button Hidden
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
                self.location = location // Capture the location when the image is taken
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Camera Access Denied"),
                  message: Text("Please enable camera access in Settings."),
                  primaryButton: .default(Text("Settings")) {
                    // Open app settings
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                  },
                  secondaryButton: .cancel())
            
        } .navigationBarBackButtonHidden(true)
    }
}

// Function to request camera access
func requestCameraAccess(completion: @escaping (Bool) -> Void) {
    switch AVCaptureDevice.authorizationStatus(for: .video) {
    case .authorized:
        completion(true) // Access granted
    case .notDetermined:
        AVCaptureDevice.requestAccess(for: .video) { granted in
            completion(granted) // Access granted or denied
        }
    default:
        completion(false) // Access denied or restricted
    }
}
