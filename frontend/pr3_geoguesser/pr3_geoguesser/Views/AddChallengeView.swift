import SwiftUI
import ImageIO
import Photos

// Image picker struct (unchanged)
struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage
    @Binding var buttonText: String // Binding for the button text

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
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

let aquaColor = Color(red: 1 / 255, green: 220 / 255, blue: 222 / 255)
let purpleColor = Color(red: 107 / 255, green: 134 / 255, blue: 254 / 255)
let orangeColor = Color(red: 252 / 255, green: 186 / 255, blue: 53 / 255)

struct AddChallengeView: View {
    @State private var image = UIImage()
    @State private var showSheetCamera = false
    @State private var buttonText: String = "Take Photo with Camera"
    @State private var showSaveButton: Bool = false // State variable to control the save button visibility

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [purpleColor, aquaColor]),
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
                    showSheetCamera = true
                }) {
                    Text(buttonText)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(orangeColor)
                        .cornerRadius(16)
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 20)

                // Show the Save Photo button only if an image has been taken
                if !image.isEmpty { // Check if the image is not empty
                    Button(action: {
                        printGPSCoordinates(from: image) // Print GPS coordinates when saving photo
                    }) {
                        Text("Save Photo")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(orangeColor)
                            .cornerRadius(16)
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .padding(.horizontal, 20)
        }
        .sheet(isPresented: $showSheetCamera) {
            ImagePicker(sourceType: .camera, selectedImage: self.$image, buttonText: self.$buttonText)
        }
    }
    

    private func printGPSCoordinates(from image: UIImage) {
        guard let imageData = image.jpegData(compressionQuality: 1.0) else {
            print("No image data available")
            return
        }

       
    }

}
