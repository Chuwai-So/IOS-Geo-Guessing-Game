//
//  AdminAddChallengeView.swift
//  pr3_geoguesser
//
//  Created by Felix Görtz on 06.11.24.
//

import SwiftUI
import PhotosUI

struct AdminAddChallengeView: View {
    /* @State private var selectedImage: UIImage?
     @State private var isPhotoPickerPresented = false
     @State private var warningMessage: String?
     */
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .opacity(1)
            .edgesIgnoringSafeArea(.all)
            
            /* VStack {
             
             Button("Add New Challenge") {
             isPhotoPickerPresented = true
             }
             .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
             .padding(.bottom, 5.0)
             
             // show warning if no GPS data is found
             if let warningMessage = warningMessage {
             Text(warningMessage)
             .foregroundColor(.red)
             .padding()
             }
             
             // show selected image, if available
             if let image = selectedImage {
             Image(uiImage: image)
             .resizable()
             .scaledToFit()
             .frame(height: 200)
             .cornerRadius(10)
             
             // show save button only if there's no warning message
             if warningMessage == nil {
             Button("Save") {
             print("Image saved!")
             // save func needs to be impl. here
             }
             .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
             .padding(.bottom, 5.0)
             }
             }
             }
             .padding()
             }
             .sheet(isPresented: $isPhotoPickerPresented) {
             PhotoPicker(selectedImage: $selectedImage, warningMessage: $warningMessage)
             } */
        }
    }
    
    
    //
    //
    //// PhotoPicker component to handle photo selection and metadata extraction
    //struct PhotoPicker: UIViewControllerRepresentable {
    //    @Binding var selectedImage: UIImage?
    //    @Binding var warningMessage: String?
    //
    //    func makeUIViewController(context: Context) -> PHPickerViewController {
    //        var configuration = PHPickerConfiguration()
    //        configuration.selectionLimit = 1
    //        configuration.filter = .images
    //
    //        let picker = PHPickerViewController(configuration: configuration)
    //        picker.delegate = context.coordinator
    //        return picker
    //    }
    //
    //    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}
    //
    //    func makeCoordinator() -> Coordinator {
    //        Coordinator(self)
    //    }
    //
    //    class Coordinator: NSObject, PHPickerViewControllerDelegate {
    //        var parent: PhotoPicker
    //
    //        init(_ parent: PhotoPicker) {
    //            self.parent = parent
    //        }
    //
    //        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
    //            picker.dismiss(animated: true)
    //
    //            guard let provider = results.first?.itemProvider else { return }
    //
    //            if provider.canLoadObject(ofClass: UIImage.self) {
    //                provider.loadObject(ofClass: UIImage.self) { (image, error) in
    //                    DispatchQueue.main.async {
    //                        self.parent.selectedImage = image as? UIImage
    //                        self.parent.warningMessage = nil  // Clear any previous warnings
    //
    //                        if let metadata = results.first?.assetIdentifier {
    //                            self.fetchGPSData(for: metadata)
    //                        } else {
    //                            self.parent.warningMessage = "Selected image has no GPS data. Please choose another image."
    //                        }
    //                    }
    //                }
    //            }
    //        }
    //
    //        private func fetchGPSData(for assetIdentifier: String) {
    //            let asset = PHAsset.fetchAssets(withLocalIdentifiers: [assetIdentifier], options: nil).firstObject
    //
    //            asset?.requestContentEditingInput(with: nil) { (input, _) in
    //                if let location = asset?.location {
    //                    print("Image GPS Data:", location)
    //                } else {
    //                    DispatchQueue.main.async {
    //                        self.parent.warningMessage = "Selected image has no GPS data. Please choose another image."
    //                    }
    //                }
    //            }
    //        }
    //    }
    }

#Preview {
    AdminAddChallengeView()
}

