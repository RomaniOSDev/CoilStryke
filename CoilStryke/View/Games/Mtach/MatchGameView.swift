//
//  MatchGameView.swift
//  CoilStryke
//
//  Created by AI on 30.01.2026.
//

import SwiftUI

private let cardImageNames = ["card1", "card2", "card3", "card4", "card5", "card6"]

struct MatchCard: Identifiable {
    let id: Int
    let symbol: String
    var isFaceUp: Bool
    var isMatched: Bool
}

struct MatchGameView: View {
    let gridSize: MatchGridSize
    
    @Environment(\.dismiss) private var dismiss
    @State private var cards: [MatchCard] = []
    @State private var firstSelectedIndex: Int? = nil
    @State private var secondSelectedIndex: Int? = nil
    @State private var canTap: Bool = true
    @State private var showWin: Bool = false
    @State private var timeRemaining: Int = 90
    @State private var isPaused: Bool = false
    @State private var timer: Timer?
    
    private let gameDuration: Int = 90
    
    private var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 8), count: gridSize.columns)
    }
    
    private var allMatched: Bool {
        cards.filter { !$0.symbol.isEmpty }.allSatisfy { $0.isMatched }
    }
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                topBar
                 Spacer()
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                        if card.symbol.isEmpty {
                            Color.clear
                                .aspectRatio(1, contentMode: .fit)
                        } else {
                            cardView(card: card, index: index)
                        }
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: newGame)
        .navigationBarBackButtonHidden()
        .overlay {
            if showWin {
                winOverlay
            }
            if isPaused {
                pauseOverlay
            }
        }
    }
    
    private var topBar: some View {
        HStack {
            Button {
                stopTimer()
                dismiss()
            } label: {
                Image(.homa)
                    .resizable()
                    .frame(width: 59, height: 50)
            }
            
            Spacer()
            
            Text("\(timeRemaining)s")
                .foregroundStyle(.white)
                .font(.headline)
                .monospacedDigit()
                .padding(.horizontal, 40)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            Spacer()
            
            Button {
                isPaused = true
                stopTimer()
            } label: {
                Image(.pause)
                    .resizable()
                    .frame(width: 59, height: 50)
            }
        }
        .padding(.horizontal)
    }
    
    private var pauseOverlay: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
            
            ZStack {
                Image(.pausePanel)
                    .resizable()
                    .frame(width: 359, height: 460)
                VStack(spacing: 24) {
                    Text("Paused")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                        .bold()
                    
                    Button {
                        isPaused = false
                        startTimer()
                    } label: {
                        Image(.nextBTN)
                            .resizable()
                            .frame(width: 240, height: 60)
                        
                    }
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(.mainPage)
                            .resizable()
                            .frame(width: 240, height: 60)
                    }
                }
                .padding(70)
                
            }
        }
    }
    
    private func cardView(card: MatchCard, index: Int) -> some View {
        let isRevealed = card.isFaceUp || card.isMatched
        return Button {
            guard canTap, !card.isMatched, !card.isFaceUp else { return }
            selectCard(at: index)
        } label: {
                if isRevealed {
                    Image(card.symbol)
                        .resizable()
                        .scaledToFit()
                        .aspectRatio(1, contentMode: .fit)
                } else {
                    Image(.backCard)
                        .resizable()
                        .scaledToFit()
                        .aspectRatio(1, contentMode: .fit)
                }
        }
        .buttonStyle(.plain)
        .disabled(card.isMatched)
    }
    
    private var winOverlay: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
            ZStack {
                Image(.pausePanel)
                    .resizable()
                    .frame(width: 359, height: 460)
                VStack(spacing: 24) {
                    Text("You win!")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                        .bold()
                    
                    Button {
                        showWin = false
                        newGame()
                    } label: {
                        Image(.restartGame)
                            .resizable()
                            .frame(width: 240, height: 60)
                    }
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(.mainPage)
                            .resizable()
                            .frame(width: 240, height: 60)
                    }
                }
                .padding(70)
                
            }
        }
    }
    
    private func selectCard(at index: Int) {
        guard canTap else { return }
        
        if firstSelectedIndex == nil {
            firstSelectedIndex = index
            cards[index].isFaceUp = true
            return
        }
        
        if firstSelectedIndex == index { return }
        
        secondSelectedIndex = index
        cards[index].isFaceUp = true
        canTap = false
        
        let first = firstSelectedIndex!
        let second = index
        
        if cards[first].symbol == cards[second].symbol {
            cards[first].isMatched = true
            cards[second].isMatched = true
            firstSelectedIndex = nil
            secondSelectedIndex = nil
            canTap = true
            if allMatched {
                switch gridSize {
                case .small: AchievementsStore.shared.unlock("ach4")
                case .medium: AchievementsStore.shared.unlock("ach5")
                case .large: AchievementsStore.shared.unlock("ach6")
                }
                showWin = true
            }
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                cards[first].isFaceUp = false
                cards[second].isFaceUp = false
                firstSelectedIndex = nil
                secondSelectedIndex = nil
                canTap = true
            }
        }
    }
    
    private func newGame() {
        let pairCount = gridSize.pairCount
        let totalCells = gridSize.rows * gridSize.columns
        let symbolPool = Array(cardImageNames.prefix(pairCount))
        
        var pairs: [String] = []
        for s in symbolPool {
            pairs.append(s)
            pairs.append(s)
        }
        
        if totalCells > pairs.count {
            pairs.append(contentsOf: repeatElement("", count: totalCells - pairs.count))
        }
        
        cards = pairs.shuffled().enumerated().map { index, symbol in
            MatchCard(id: index, symbol: symbol, isFaceUp: false, isMatched: false)
        }
        
        firstSelectedIndex = nil
        secondSelectedIndex = nil
        canTap = true
        timeRemaining = gameDuration
        stopTimer()
        startTimer()
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            guard !isPaused else { return }
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                stopTimer()
            }
        }
        RunLoop.main.add(timer!, forMode: .common)
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

#Preview {
    NavigationStack {
        MatchGameView(gridSize: .small)
    }
}
