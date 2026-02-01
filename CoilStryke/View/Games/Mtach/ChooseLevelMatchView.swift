//
//  ChooseLevelMatchView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 30.01.2026.
//

import SwiftUI

enum MatchGridSize: String, CaseIterable, Identifiable {
    case small = "2×2"
    case medium = "3×3"
    case large = "3×4"
    
    var id: String { rawValue }
    
    var rows: Int {
        switch self {
        case .small: return 2
        case .medium: return 3
        case .large: return 3
        }
    }
    
    var columns: Int {
        switch self {
        case .small: return 2
        case .medium: return 3
        case .large: return 4
        }
    }
    
    var pairCount: Int {
        (rows * columns) / 2
    }
}

struct ChooseLevelMatchView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedSize: MatchGridSize? = .small
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            Image(.backGames)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Text("Choose grid size")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.center)
                
                Text("Find 2 identical cards")
                    .foregroundStyle(.white.opacity(0.9))
                    .font(.headline)
                
                VStack(spacing: 16) {
                    ForEach(MatchGridSize.allCases) { size in
                        sizeButton(size)
                    }
                }
                
                if let size = selectedSize {
                    NavigationLink {
                        MatchGameView(gridSize: size)
                    } label: {
                        Text("Start game")
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    }
                    .padding(.top, 24)
                }
                
                Spacer()
            }
            .padding()
        }
    }
    
    private func sizeButton(_ size: MatchGridSize) -> some View {
        let isSelected = size == selectedSize
        return Button {
            selectedSize = size
        } label: {
            HStack {
                Text(size.rawValue)
                    .foregroundStyle(.white)
                    .font(.title2)
                    .bold()
                Text("(\(size.pairCount) pairs)")
                    .foregroundStyle(.white.opacity(0.8))
                    .font(.subheadline)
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
        ChooseLevelMatchView()
    }
}
