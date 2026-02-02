//
//  AchievementsView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import SwiftUI

struct AchievementsView: View {
    @StateObject private var viewModel = AchievemetsViewModel()
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                Text("Achievements")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold()
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(viewModel.achievements) { achievement in
                            achievementCell(achievement)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding()
        }
        .onAppear {
            viewModel.reload()
        }
    }
    
    private func achievementCell(_ achievement: Achievement) -> some View {
        VStack(spacing: 8) {
            ZStack(alignment: .bottomTrailing) {
                Image(achievement.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
                    .opacity(achievement.isUnlocked ? 1 : 0.5)
                
                if !achievement.isUnlocked {
                    Image(systemName: "lock.fill")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .padding(8)
                        .background(Circle().fill(Color.black.opacity(0.6)))
                        .padding(6)
                }
            }
            
            Text(achievement.name)
                .foregroundStyle(.white)
                .font(.caption)
                .lineLimit(2)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    AchievementsView()
}
