/*import SwiftUI

struct ProfileSettingsView: View {
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Spacer().frame(height: 80)
                    
                    // Profile Picture
                    VStack {
                        ProfileSettingsImage(image: Image("emoemoji"))
                            .frame(width: 400)
                            .clipShape(Circle())
                            .scaleEffect(4)
                            .shadow(radius: 15)
                        
                        Spacer().frame(height: 130)
                        
                        Button(action: {
                            // Add action to change profile picture
                        }) {
                            Text("Change")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    }
                    .frame(height: 280)
                    
                    Spacer().frame(height: 50)
                    
                    VStack {
                        // High Score
                        HStack {
                            Text("High Score:")
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer()
                            Text("12345") // Replace with dynamic value
                                .foregroundColor(.white)
                        }
                        .frame(height: 80)
                        .padding(.horizontal, 40)
                        
                        // Username
                        HStack {
                            Text("BigPapa") // replace with dynamic value
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer()
                            Button(action: {
                                // Add action to change username
                                
                                print("username changed")
                            }) {
                                Text("Change")
                            }
                            .buttonStyle(UISettingsButton(backgroundColor: ColorsEnum.coolWhiteColor))
                            .frame(width: 80)
                        }
                        .padding(.horizontal, 40)
                    }
                    .frame(width: 350)
                    
                    Spacer()
                    
                    // Buttons at the bottom
                    VStack(spacing: 15) {
                        
                        
                        Button(action: {
                            print("password changed")
                        }) {
                            Text("Change Password")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor)).opacity(0.9)
                        
                        NavigationLink(destination: HomeView()) {
                            Text("Back Home")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor))//.border(.black)
                    }
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}*/

import SwiftUI
import PhotosUI

struct ProfileSettingsView: View {
    
    @ObservedObject var viewModel: ProfileViewModel
  //  @State private var profileImage: UIImage? = UIImage(named: "emoemoji")
    @State private var showImagePicker: Bool = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Spacer().frame(height: 80)
                    
                    // Profile Picture
                    VStack {
                        ProfileSettingsImage(uiImage: viewModel.profileImage, frameSize: 150)
                        
                        Spacer().frame(height: 130)
                        
                        Button(action: {
                            showActionSheet()
                        }) {
                            Text("Change")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor))
                    }
                    .frame(height: 280)
                    
                    Spacer().frame(height: 50)
                    
                    VStack {
                        // High Score
                        HStack {
                            Text("High Score:")
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer()
                            Text("12345") // Replace with dynamic value
                                .foregroundColor(.white)
                        }
                        .frame(height: 80)
                        .padding(.horizontal, 40)
                        
                        // Username
                        HStack {
                            Text("BigPapa") // replace with dynamic value
                                .font(.headline)
                                .fontWeight(.heavy)
                                .foregroundColor(.white)
                            Spacer()
                            Button(action: {
                                print("username changed")
                            }) {
                                Text("Change")
                            }
                            .buttonStyle(UISettingsButton(backgroundColor: ColorsEnum.coolWhiteColor))
                            .frame(width: 80)
                        }
                        .padding(.horizontal, 40)
                    }
                    .frame(width: 350)
                    
                    Spacer()
                    
                    // Buttons at the bottom
                    VStack(spacing: 15) {
                        Button(action: {
                            print("password changed")
                        }) {
                            Text("Change Password")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor)).opacity(0.9)
                        
                        NavigationLink(destination: HomeView(viewModel: viewModel)) {

                            Text("Back Home")
                        }
                        .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor))
                    }
                    .padding(.bottom, 30)
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ProfileImagePicker(sourceType: sourceType, selectedImage: $viewModel.profileImage)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private func showActionSheet() {
        let alertController = UIAlertController(title: "Change Profile Picture", message: nil, preferredStyle: .actionSheet)
        
        let cameraAction = UIAlertAction(title: "Take Picture", style: .default) { _ in
            self.sourceType = .camera
            self.showImagePicker = true
        }
        let libraryAction = UIAlertAction(title: "Choose from Library", style: .default) { _ in
            self.sourceType = .photoLibrary
            self.showImagePicker = true
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        alertController.addAction(cameraAction)
        alertController.addAction(libraryAction)
        alertController.addAction(cancelAction)
        
        UIApplication.shared.windows.first?.rootViewController?.present(alertController, animated: true, completion: nil)
    }
}

struct ProfileImagePicker: UIViewControllerRepresentable {
    var sourceType: UIImagePickerController.SourceType
    @Binding var selectedImage: UIImage?
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = context.coordinator
        imagePicker.sourceType = sourceType
        imagePicker.allowsEditing = true
        return imagePicker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ProfileImagePicker
        
        init(_ parent: ProfileImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.editedImage] as? UIImage {
                parent.selectedImage = image
            } else if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
            }
            picker.dismiss(animated: true, completion: nil)
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true, completion: nil)
        }
    }
}

struct UISettingsButton: ButtonStyle {
    
    let backgroundColor: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(width: 120, height: 30)
            .background(backgroundColor)
            .foregroundColor(.white)
            .cornerRadius(10)
            .scaleEffect(configuration.isPressed ? 1.2 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
            .textCase(.uppercase)
            .fontWeight(.semibold)
            .fontWidth(.standard)
    }
}

#Preview {
    ProfileSettingsView(viewModel: ProfileViewModel())
}
