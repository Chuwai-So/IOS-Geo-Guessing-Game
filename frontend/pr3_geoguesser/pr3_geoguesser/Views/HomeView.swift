//
//  ContentView.swift
//  pr3_geoguesser
//
//  Created by Julian Schatten on 29.10.24.
//

import SwiftUI

struct HomeView: View {
    
    let darkBlueColor = Color(red: 79 / 255, green: 157 / 255, blue: 245 / 255)
    let aquaColor = Color(red: 1 / 255, green: 220 / 255, blue: 222 / 255)
    let purpleColor = Color(red: 107 / 255, green: 134 / 255, blue: 254 / 255)
    
    var body: some View {
        VStack {
            Button("Play Game") {
                print("pressed play game button")
            }
            Button("Leaderboard") {
                print("pressed play game button")
            }
            Button("Upload new") {
                print("pressed upload new")
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [purpleColor, aquaColor]),
                startPoint: .top,
                endPoint: .bottom
            )
            .opacity(1)
            .edgesIgnoringSafeArea(.all)
        )
    }
}

#Preview {
    HomeView()
}
