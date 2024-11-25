//
//  ChallengeRequestView.swift
//  pr3_geoguesser
//
//  Created by Felix Görtz on 01.11.24.
//

import SwiftUI

struct ChallengeRequestView: View {
    
    @ObservedObject var viewModel: ProfileViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [ColorsEnum.purpleColor, ColorsEnum.aquaColor]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .opacity(1)
                .edgesIgnoringSafeArea(.all)
                
                
                
                VStack {
                    Text("Challenge request was send. You will recieve a message, when your challenge gets accepted or denied.")
                        .font(.headline)
                        .padding(.top, 10.0)
                        .padding(.bottom, 100.0)
                        .padding(.leading, 20.0)
                        .padding(.trailing, 20.0)
                        .foregroundColor(.white)
                        
                    
                    
                    NavigationLink(destination: HomeView(viewModel: viewModel)
                        .navigationBarBackButtonHidden(true)) {
                        
                        Text("Go back to Home")
                    }
                    .buttonStyle(UIGameButton(backgroundColor: ColorsEnum.redColor))
                    .padding(.bottom, 5.0)
                }
            }
        }
    }
}


#Preview {
    ChallengeRequestView(viewModel: ProfileViewModel())
}
