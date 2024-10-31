//
//  AddChallengeView.swift
//  pr3_geoguesser
//
//  Created by Felix Görtz on 31.10.24.
//

import Foundation
import SwiftUI


//Image picker import from tutorial (dont know how exactly it works)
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

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePicker>) {

    }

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
struct AddChallengeView: View {
    @State private var image = UIImage()
    @State private var showSheetCamera = false

    var body: some View {
            VStack {
                    Image(uiImage: self.image)
                  .resizable()
                  .cornerRadius(25)
                  .frame(width: 400, height: 400)
                  .background(Color.black.opacity(0.2))
                  .aspectRatio(contentMode: .fill)
                  .clipShape(Circle())
            
                
                Text("Take Photo with Camera")
                               .font(.headline)
                               .frame(maxWidth: .infinity)
                               .frame(height: 50)
                               .background(LinearGradient(gradient: Gradient(colors: [Color.red, Color.orange]), startPoint: .top, endPoint: .bottom))
                               .cornerRadius(16)
                               .foregroundColor(.white)
                               .padding(.horizontal, 20)
                               .padding(.top, 10)
                               .onTapGesture {
                                   showSheetCamera = true
                               }
                       
            }
        .padding(.horizontal, 20)
        .sheet(isPresented: $showSheetCamera) {
                ImagePicker(sourceType: .camera, selectedImage: self.$image)
            }
    }
    
   
}
