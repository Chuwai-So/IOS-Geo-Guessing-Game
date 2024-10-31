import SwiftUI

// Image picker struct (unchanged)
struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage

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

                // Change Text to Button with orange background color
                Button(action: {
                    showSheetCamera = true // Show camera when tapped
                }) {
                    Text("Take Photo with Camera")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(orangeColor) // Use orangeColor for button background
                        .cornerRadius(16)
                        .foregroundColor(.white) // Set text color to white
                }
                .padding(.horizontal, 20)
            }
            .padding(.horizontal, 20)
        }
        .sheet(isPresented: $showSheetCamera) {
            ImagePicker(sourceType: .camera, selectedImage: self.$image)
        }
    }
}
