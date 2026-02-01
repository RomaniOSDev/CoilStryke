//
//  SelectQuizLevelView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 29.01.2026.
//

import SwiftUI

struct SelectQuizLevelView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedLevel: QuizLevel? = .easy
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Text("Select quiz level")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 16) {
                    ForEach(QuizLevel.allCases) { level in
                        levelButton(level)
                    }
                }
                
                if let level = selectedLevel {
                    NavigationLink {
                        QuizView(level: level, onMainPage: { dismiss() })
                    } label: {
                        Text("Start quiz")
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    }
                    .padding(.top, 24)
                } else {
                    Text("Choose a level to start")
                        .foregroundStyle(.white.opacity(0.7))
                        .padding(.top, 24)
                }
                
                Spacer()
            }
            .padding()
        }
    }
    
    private func levelButton(_ level: QuizLevel) -> some View {
        let isSelected = level == selectedLevel
        
        return Button {
            selectedLevel = level
        } label: {
            HStack {
                Text(level.title)
                    .foregroundStyle(.white)
                    .font(.headline)
                
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(isSelected ? Color.accentColor.opacity(0.9) : Color.black.opacity(0.5))
            )
        }
    }
}

#Preview {
    NavigationStack {
        SelectQuizLevelView()
    }
}

