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
                
                VStack(spacing: 24) {
                    HStack(spacing: 24) {
                        levelButton(.easy)
                        levelButton(.medium)
                    }
                    HStack {
                        Spacer()
                        levelButton(.hard)
                        Spacer()
                    }
                }
                
                if let level = selectedLevel {
                    NavigationLink {
                        QuizView(level: level, onMainPage: { dismiss() })
                    } label: {
                        Image(.continueBtn)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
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
            Image(level.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
        }
    }
}

#Preview {
    NavigationStack {
        SelectQuizLevelView()
    }
}

