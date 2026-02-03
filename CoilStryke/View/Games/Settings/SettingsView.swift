//
//  SettingsView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    @State private var showResetAlert = false
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            VStack(spacing: 30){
                Text("settings")
                    .textCase(.uppercase)
                    .font(.system(size: 30, weight: .heavy, design: .monospaced))
                    .foregroundStyle(.white)
                Button {
                    rateApp()
                } label: {
                    Image(.rateUpBTN)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
                
                Button {
                    showResetAlert = true
                } label: {
                    Image(.resetBTN)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
                
                Button {
                    
                    if let url = URL(string: "https://www.termsfeed.com/live/3a590d41-6590-4baa-a4ee-4ba77e92a5a7") {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Image(.policyBTN)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }


            }
            .padding(50)
            .background {
                Image(.pausePanel)
                    .resizable()
            }
            .padding()
        }
        .alert("Reset achievements?", isPresented: $showResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                AchievementsStore.shared.reset()
            }
        } message: {
            Text("All earned achievements will be cleared. This cannot be undone.")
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
