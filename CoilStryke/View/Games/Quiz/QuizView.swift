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
                Text(level.title)
                    .foregroundStyle(.white)
                    .font(.title2)
                    .bold()
                
                if showResult {
                    resultView
                } else {
                    quizContent
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var quizContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Question \(currentIndex + 1) of \(questions.count)")
                .foregroundStyle(.white.opacity(0.8))
                .font(.subheadline)
            
            Text(currentQuestion.text)
                .foregroundStyle(.white)
                .font(.title2)
                .bold()
                .multilineTextAlignment(.leading)
            
            VStack(spacing: 12) {
                ForEach(currentQuestion.options.indices, id: \.self) { index in
                    answerButton(for: index)
                }
            }
            
            Button(action: handleNext) {
                Text(isLastQuestion ? "Finish" : "Next")
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(selectedAnswerIndex == nil ? .gray.opacity(0.6) : Color.accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .disabled(selectedAnswerIndex == nil)
        }
    }
    
    private var resultView: some View {
        VStack(spacing: 24) {
            Text("Quiz finished!")
                .foregroundStyle(.white)
                .font(.title)
                .bold()
            
            Text("You answered \(correctCount) out of \(questions.count) correctly.")
                .foregroundStyle(.white)
                .font(.title3)
            
            Button {
                restart()
            } label: {
                Text("Play again")
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            
            Button {
                dismiss()
                onMainPage?()
            } label: {
                Text("Main page")
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.black.opacity(0.6))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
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
                Text(optionText)
                    .foregroundStyle(.white)
                    .padding(.vertical, 10)
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(isSelected ? Color.accentColor.opacity(0.8) : Color.black.opacity(0.4))
            )
        }
    }
    
    private func handleNext() {
        guard let selected = selectedAnswerIndex else { return }
        
        if selected == currentQuestion.correctIndex {
            correctCount += 1
        }
        
        if isLastQuestion {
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

