//
//  FruitCatchGameView.swift
//  CoilStryke
//
//  Created by AI on 30.01.2026.
//

import SwiftUI

enum FruitType: String, CaseIterable {
    case pomegranate = "🍎"
    case plum = "🍑"
    case strawberry = "🍓"
    case cherry = "🍒"
    case pear = "🍐"
    case orange = "🍊"
    case watermelon = "🍉"
    case lightning = "⚡️"
    case bomb = "💣"
    
    var points: Int {
        switch self {
        case .lightning: return 0
        case .bomb: return 0
        default: return 10
        }
    }
    
    var isBonus: Bool { self == .lightning }
    var isPenalty: Bool { self == .bomb }
}

struct FallingFruit: Identifiable {
    let id = UUID()
    let type: FruitType
    var yPosition: CGFloat
    let xPosition: CGFloat
}

struct FruitCatchGameView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var fruits: [FallingFruit] = []
    @State private var score: Int = 0
    @State private var lives: Int = 3
    @State private var timeRemaining: Int = 60
    @State private var isGameActive: Bool = false
    @State private var showGameOver: Bool = false
    @State private var isPaused: Bool = false
    
    private let fruitSize: CGFloat = 50
    private let fallSpeed: Double = 4.0
    private let spawnInterval: Double = 1.0
    
    var body: some View {
        ZStack {
            Image(.backCatch)
                .resizable()
                .ignoresSafeArea()
            
            GeometryReader { geometry in
                ZStack {
                    ForEach(fruits) { fruit in
                        Text(fruit.type.rawValue)
                            .font(.system(size: fruitSize))
                            .position(x: fruit.xPosition, y: fruit.yPosition)
                            .onTapGesture {
                                catchFruit(fruit, in: geometry)
                            }
                    }
                }
            }
            
            VStack {
                //MARK: - Top
                HStack {
                    
                    
                    Button {
                        isPaused = true
                    } label: {
                        Image(.pause)
                            .resizable()
                            .frame(width: 59, height: 50)
                    }
                    
                    Spacer()
                    
                    Text("\(score)")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .padding(12)
                        .background(Color.black.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        ForEach(0..<lives, id: \.self) { _ in
                            Text("⚡️")
                                .font(.title)
                        }
                    }
                    .padding(12)
                    .background(Color.black.opacity(0.6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Spacer()
                    
                    Text("\(timeRemaining)s")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .padding(12)
                        .background(Color.black.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    Button {
                        dismiss()
                    } label: {
                        Image(.homa)
                            .resizable()
                            .frame(width: 59, height: 50)
                        
                    }
                }
                .padding()
                
                Spacer()
                
            }
            
            if showGameOver {
                gameOverOverlay
            }
            
            if isPaused {
                pauseOverlay
            }
        }
        .navigationBarBackButtonHidden()
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            startGame()
        }
    }
    
    private var gameOverOverlay: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
            
            ZStack {
                Image(.pausePanel)
                    .resizable()
                    .frame(width: 350, height: 470)
                VStack(spacing: 24) {
                    Text("Game Over!")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                        .bold()
                    
                    Text("Final Score: \(score)")
                        .foregroundStyle(.white)
                        .font(.title2)
                    
                    Button {
                        restartGame()
                    } label: {
                        Image(.restartGame)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(.mainPage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                }
                .padding(70)
            }
            
        }
    }
    
    private var pauseOverlay: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
            
            ZStack {
                Image(.pausePanel)
                    .resizable()
                    .frame(width: 350, height: 470)
                VStack(spacing: 24) {
                    Text("Paused")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                        .bold()
                    
                    Button {
                        isPaused = false
                    } label: {
                        Image(.nextBTN)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    
                    Button {
                        isPaused = false
                        restartGame()
                    } label: {
                        Image(.restartGame)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(.mainPage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                }
                .padding(70)
                
            }
        }
    }
    
    private func startGame() {
        score = 0
        lives = 3
        timeRemaining = 60
        fruits.removeAll()
        isGameActive = true
        showGameOver = false
        
        startTimers()
    }
    
    private func restartGame() {
        showGameOver = false
        startGame()
    }
    
    private func startTimers() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            guard isGameActive else {
                timer.invalidate()
                return
            }
            guard !isPaused else { return }
            
            timeRemaining -= 1
            if timeRemaining <= 0 {
                endGame()
                timer.invalidate()
            }
        }
        
        Timer.scheduledTimer(withTimeInterval: spawnInterval, repeats: true) { timer in
            guard isGameActive else {
                timer.invalidate()
                return
            }
            guard !isPaused else { return }
            spawnFruit()
        }
        
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { timer in
            guard isGameActive else {
                timer.invalidate()
                return
            }
            guard !isPaused else { return }
            updateFruits()
        }
    }
    
    private func spawnFruit() {
        let screenWidth = UIScreen.main.bounds.width
        let randomX = CGFloat.random(in: fruitSize...(screenWidth - fruitSize))
        let randomType = FruitType.allCases.randomElement()!
        
        let newFruit = FallingFruit(
            type: randomType,
            yPosition: -fruitSize,
            xPosition: randomX
        )
        
        fruits.append(newFruit)
    }
    
    private func updateFruits() {
        let screenHeight = UIScreen.main.bounds.height
        
        for index in fruits.indices.reversed() {
            fruits[index].yPosition += fallSpeed
            
            if fruits[index].yPosition > screenHeight + fruitSize {
                let fruit = fruits[index]
                fruits.remove(at: index)
                
                if !fruit.type.isBonus && !fruit.type.isPenalty {
                    score -= 10
                    if score < 0 { score = 0 }
                }
            }
        }
    }
    
    private func catchFruit(_ fruit: FallingFruit, in geometry: GeometryProxy) {
        guard !isPaused else { return }
        guard let index = fruits.firstIndex(where: { $0.id == fruit.id }) else { return }
        
        fruits.remove(at: index)
        
        if fruit.type.isBonus {
            if lives < 3 {
                lives += 1
            }
        } else if fruit.type.isPenalty {
            lives -= 1
            if lives <= 0 {
                endGame()
            }
        } else {
            score += fruit.type.points
        }
    }
    
    private func endGame() {
        isGameActive = false
        if score >= 300 { AchievementsStore.shared.unlock("ach9") }
        if score >= 200 { AchievementsStore.shared.unlock("ach8") }
        if score >= 100 { AchievementsStore.shared.unlock("ach7") }
        fruits.removeAll()
        showGameOver = true
    }
}

#Preview {
    NavigationStack {
        FruitCatchGameView()
    }
}
