//
//  QuizView.swift
//  CoilStryke
//
//  Created by AI on 29.01.2026.
//

import SwiftUI

struct QuizView: View {
    let level: QuizLevel
    var onMainPage: (() -> Void)? = nil
    
    @Environment(\.dismiss) private var dismiss
    @State private var currentIndex: Int = 0
    @State private var selectedAnswerIndex: Int? = nil
    @State private var showResult: Bool = false
    @State private var correctCount: Int = 0
    
    private var questions: [QuizQuestion] {
        QuizData.questions(for: level)
    }
    
    private var currentQuestion: QuizQuestion {
        questions[currentIndex]
    }
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                //MARK: - Top bar
                HStack {
                    Button {
                        dismiss()
                        onMainPage?()
                    } label: {
                        Image(.homa)
                            .resizable()
                            .frame(width: 59, height: 50)
                    }
                    
                    Spacer()
                    
                    Text("Question \(currentIndex + 1)/\(questions.count)")
                        .foregroundStyle(.white)
                        .font(.system(size: 28, weight: .heavy, design: .monospaced))
                        .minimumScaleFactor(0.5)
                        .padding(10)
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.yellow, lineWidth: 3)
                        }
                    
                    Spacer()
                    
                    Color.clear
                        .frame(width: 44, height: 44)
                }
                
                if showResult {
                    resultView
                } else {
                    quizContent
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationBarBackButtonHidden()
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var quizContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            Spacer()
            ZStack{
                Image(.backForQuestion)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                
                Text(currentQuestion.text)
                    .foregroundStyle(.black)
                    .font(.system(size: 28, weight: .heavy, design: .monospaced))
                    .minimumScaleFactor(0.5)
            }
            
            VStack(spacing: 12) {
                ForEach(currentQuestion.options.indices, id: \.self) { index in
                    answerButton(for: index)
                }
            }
            Spacer()
            Button(action: handleNext) {
                Image(.continueBtn)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
            .disabled(selectedAnswerIndex == nil)
        }
    }
    
    private var resultView: some View {
        ZStack {
            Image(.pausePanel)
                .resizable()
            VStack(spacing: 24) {
                Text("Quiz finished!")
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                
                Text("You answered \(correctCount) out of \(questions.count) correctly.")
                    .foregroundStyle(.white)
                    .font(.title3)
                    .multilineTextAlignment(.center)
                
                Button {
                    restart()
                } label: {
                    Image(.restartGame)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
                
                Button {
                    dismiss()
                    onMainPage?()
                } label: {
                    Image(.mainPage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
            }.padding(50)
        }
    }
    
    private var isLastQuestion: Bool {
        currentIndex == questions.count - 1
    }
    
    private func answerButton(for index: Int) -> some View {
        let optionText = currentQuestion.options[index]
        let isSelected = index == selectedAnswerIndex
        
        return Button {
            selectedAnswerIndex = index
        } label: {
            HStack {
                Spacer()
                Text(optionText)
                    .foregroundStyle(.white)
                    .font(.system(size: 24, weight: .heavy, design: .monospaced))
                    .minimumScaleFactor(0.5)
                
                Spacer()
            }
            
            .padding(10)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.yellow, lineWidth: 3)
            }
            .background(content: {
                Color(.blue).opacity(0.6)
            })
        }
    }
    
    private func handleNext() {
        guard let selected = selectedAnswerIndex else { return }
        
        if selected == currentQuestion.correctIndex {
            correctCount += 1
        }
        
        if isLastQuestion {
            switch level {
            case .easy: AchievementsStore.shared.unlock("ach1")
            case .medium: AchievementsStore.shared.unlock("ach2")
            case .hard: AchievementsStore.shared.unlock("ach3")
            }
            showResult = true
        } else {
            currentIndex += 1
            selectedAnswerIndex = nil
        }
    }
    
    private func restart() {
        currentIndex = 0
        selectedAnswerIndex = nil
        correctCount = 0
        showResult = false
    }
}

#Preview {
    QuizView(level: .easy)
}

