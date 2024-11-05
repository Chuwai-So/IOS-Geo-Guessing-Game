//
//  ProfileView.swift
//  pr3_geoguesser
//
//  Created by Felix Görtz on 31.10.24.
//

import SwiftUI

struct ProfileSettingsImage: View {
    var image: Image
    
    var body: some View {
           image
               .resizable()
               .scaledToFill() // Fixed typo
               .frame(width: 50, height: 50) // Specifies both width and height for consistency
               .clipShape(Circle())
               .overlay {
                   Circle().stroke(Color.black, lineWidth: 4)
               }
               .shadow(radius: 7)
       }
}

#Preview {
    ProfileSettingsImage(image: Image("r1"))
}
    
