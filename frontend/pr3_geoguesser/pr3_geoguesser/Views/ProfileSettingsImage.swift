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
            .scaledToFit()
            .frame(width: 50, alignment: .center)
            .clipShape(Circle())
            .overlay{
                Circle().stroke(.black, lineWidth: 4)
            }
            .shadow(radius: 7)
            
    }
}

#Preview {
    ProfileSettingsImage(image: Image("emoemoji"))
}
