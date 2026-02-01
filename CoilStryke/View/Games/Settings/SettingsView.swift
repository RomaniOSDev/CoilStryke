//
//  SettingsView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    var body: some View {
        ZStack{
            Image(.backCatch)
                .resizable()
                .ignoresSafeArea()
            VStack{
                Button {
                    rateApp()
                } label: {
                    Text("Rate App")
                }
                
                Button {
                    
                    if let url = URL(string: "https://github.com/RomanGlavatskiy/CoilStryke/blob/main/LICENSE") {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Text("Terms")
                }
                
                Button {
                    
                    if let url = URL(string: "https://github.com/RomanGlavatskiy/CoilStryke/blob/main/LICENSE") {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Text("Policy")
                }


            }.padding()
        }
    }
    
    private func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}

#Preview {
    SettingsView()
}
