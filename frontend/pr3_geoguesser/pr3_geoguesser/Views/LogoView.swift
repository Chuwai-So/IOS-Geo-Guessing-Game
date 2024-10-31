//
//  LogoView.swift
//  pr3_geoguesser
//
//  Created by Robert Jurczak on 31/10/2024.
//

import SwiftUI

struct LogoView: View {
    var image: Image
    
    var body: some View {
        image
            .resizable()
            .scaledToFit()
            .frame(width: 170, alignment: .center)
            .clipShape(Circle())
            .overlay{
                Circle().stroke(.blue, lineWidth: 4)
            }
            .shadow(radius: 7)
            
    }
}

#Preview {
    LogoView(image: Image("wopagangnamstyle"))
}
