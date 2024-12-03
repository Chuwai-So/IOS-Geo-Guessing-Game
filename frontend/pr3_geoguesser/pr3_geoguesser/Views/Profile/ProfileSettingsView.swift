import SwiftUI
import PhotosUI

struct ProfileSettingsView: View {
    
    @ObservedObject var viewModel: ProfileViewModel
    @State private var showImagePicker: Bool = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @State private var newUsername: String = AccessControlManager.globalAccessManager.currentUser?.userName ?? "Anon" //+ " (tap to change)"
    @State private var newPassword: String = ""
    @State private var showActionSheet: Bool = false
    @EnvironmentObject var accessControlManager: AccessControlManager
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
                Spacer().frame(height: 70)
                // Profile Picture
                VStack {
                    ProfileSettingsImage(uiImage: viewModel.profileImage, frameSize: 200)
                    
                    Spacer().frame(height: 40)
                    
                    Button(action: {
                        showActionSheet = true
                    }) {
                        Text("Change")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: .black.opacity(0.1)))
                }
                .frame(height: 250)
                
                Spacer().frame(height: 60)
                
                VStack(spacing: 30) {
                    // High Score
                    HStack {
                        Text("High Score:")
                            .font(.headline)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                        Spacer()
                        var highscore = AccessControlManager.globalAccessManager.currentUser?.highestScore ?? -1
                        Text("\(highscore)")
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 40)
                    
                    // Username
                    HStack {
                        var username = AccessControlManager.globalAccessManager.currentUser?.userName ?? "Anon" //+ " (tap to change)"
                        TextField("Enter new username", text: $newUsername)                            .font(.headline)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                        Spacer()
                        Text("← Tap to change").font(.headline).fontWeight(.light).foregroundColor(.white)
                    }
                    .padding(.horizontal, 40)
                    
                    HStack {
                        SecureField("*******", text: $newPassword)
                      // Text("*******")
                            .font(.headline)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                       // Spacer()
                        Text("← Tap to change").font(.headline).fontWeight(.light).foregroundColor(.white)
                        .frame(width: 126)
                    }
                    .padding(.horizontal, 40)
                    
                }
                .frame(width: 350)
                
                Spacer().frame(height: 100)
                
                // Buttons at the bottom
                VStack(spacing: 15) {
                    Button(action: {
                        Task {
                             await saveProfilePicture()
                             await ChangePassword(newPassword: newPassword)
                             await changeUsername(newUsername: newUsername)
                        }
                    }) {
                        Text("Save changes")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.orangeColor)).opacity(0.9)
                    
                    NavigationLink(destination: HomeView(viewModel: viewModel )) {
                        Text("Back Home")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.coolWhiteColor))
                }
                .padding(.bottom, 30)
            }
        }
        .onAppear() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                print(AccessControlManager.globalAccessManager.currentUser?.userName ?? "no user found")
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showImagePicker) {
            ProfileImagePicker(sourceType: sourceType, selectedImage: $viewModel.profileImage)
        }
        .actionSheet(isPresented: $showActionSheet) {
            ActionSheet(
                title: Text("Change Profile Picture"),
                buttons: [
                    .default(Text("Take Picture")) {
                        sourceType = .camera
                        showImagePicker = true
                    },
                    .default(Text("Choose from Library")) {
                        sourceType = .photoLibrary
                        showImagePicker = true
                    },
                    .cancel()
                ]
            )
        }
        
    }
    func changeUsername(newUsername: String) async {
        guard var currentUser = AccessControlManager.globalAccessManager.currentUser else {
            print("Error: No user is currently logged in.")
            return
        }
        
        currentUser.userName = newUsername // Update the username
        
        do {
            let updatedUser = try await Factory.createUserService().updateUser(user: currentUser)
            AccessControlManager.globalAccessManager.currentUser = updatedUser // Update the current user in access control manager
            print("Username successfully updated to \(updatedUser.userName)")
        } catch {
            print("Failed to update username: \(error.localizedDescription)")
        }
    }
    func ChangePassword(newPassword: String) async{
        guard var currentUser = AccessControlManager.globalAccessManager.currentUser else {
            print("Error: No user is currently logged in.")
            return
        }
        
        currentUser.password = newPassword 
        
        do {
            let updatedUser = try await Factory.createUserService().updateUser(user: currentUser)
            AccessControlManager.globalAccessManager.currentUser = updatedUser
            print("Password successfully updated")
                  
        }catch {
                print("Failed to update password: \(error.localizedDescription)")
            }
    }
    
    func saveProfilePicture() async {
        guard let profileImage = viewModel.profileImage else {
            print("No profile image selected")
            return
        }
        do {
            let imageURLString = try Factory.createChallengeService().translateURL(image: profileImage)
            
            var userToChange = try await Factory.createUserService().getUserById(userId: 4)
            
            userToChange.pfpUrl = imageURLString
            //userToChange.pfpUrl = "insertedFromApp"
            
            try await Factory.createUserService().updateUser(user: userToChange)
            
            print("Successfully updated user profile picture!")
            
        } catch {
            print("Error translating image: \(error)")
        }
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
