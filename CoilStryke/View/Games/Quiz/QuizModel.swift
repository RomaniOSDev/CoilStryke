//
//  QuizModel.swift
//  CoilStryke
//
//  Created by AI on 29.01.2026.
//

import Foundation

enum QuizLevel: Int, CaseIterable, Identifiable {
    case easy = 1
    case medium = 2
    case hard = 3
    
    var id: Int { rawValue }
    
    var title: String {
        switch self {
        case .easy: return "Level 1 – Easy"
        case .medium: return "Level 2 – Medium"
        case .hard: return "Level 3 – Hard"
        }
    }
    
    var image: ImageResource {
        switch self {
        case .easy: return .easyLabel
        case .medium: return .mediumLabel
        case .hard: return .hardLabel
        }
    }
}

struct QuizQuestion: Identifiable {
    let id: Int              // 1...30
    let level: QuizLevel
    let text: String
    let options: [String]    // always 3
    let correctIndex: Int    // 0, 1, or 2
}

enum QuizData {
    
    static let allQuestions: [QuizQuestion] = [
        // LEVEL 1 (EASY) – 1...10
        QuizQuestion(
            id: 1,
            level: .easy,
            text: "Red round fruit?",
            options: ["Apple", "Banana", "Pear"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 2,
            level: .easy,
            text: "Yellow sour fruit?",
            options: ["Orange", "Lemon", "Apple"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 3,
            level: .easy,
            text: "Long yellow fruit?",
            options: ["Cucumber", "Banana", "Kiwi"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 4,
            level: .easy,
            text: "What flashes in a storm?",
            options: ["Sun", "Lightning", "Cloud"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 5,
            level: .easy,
            text: "Round orange fruit?",
            options: ["Orange", "Apple", "Plum"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 6,
            level: .easy,
            text: "Green fruit?",
            options: ["Kiwi", "Cherry", "Peach"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 7,
            level: .easy,
            text: "What is loud after lightning?",
            options: ["Wind", "Thunder", "Rain"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 8,
            level: .easy,
            text: "Monkey’s favorite fruit?",
            options: ["Apple", "Banana", "Watermelon"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 9,
            level: .easy,
            text: "Where is lightning?",
            options: ["Underground", "In water", "In the sky"],
            correctIndex: 2
        ),
        QuizQuestion(
            id: 10,
            level: .easy,
            text: "Fruit with a stem?",
            options: ["Pear", "Watermelon", "Pineapple"],
            correctIndex: 0
        ),
        
        // LEVEL 2 (MEDIUM) – 11...20
        QuizQuestion(
            id: 11,
            level: .medium,
            text: "Fruit with a pit?",
            options: ["Cherry", "Banana", "Watermelon"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 12,
            level: .medium,
            text: "Fruit that grows in a bunch?",
            options: ["Apple", "Grapes", "Pear"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 13,
            level: .medium,
            text: "When is lightning easier to see?",
            options: ["Day", "Night", "Morning"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 14,
            level: .medium,
            text: "Biggest fruit?",
            options: ["Apple", "Watermelon", "Orange"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 15,
            level: .medium,
            text: "What comes with lightning?",
            options: ["Snow", "Thunder", "Fog"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 16,
            level: .medium,
            text: "Fruit for jam?",
            options: ["Strawberry", "Cucumber", "Onion"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 17,
            level: .medium,
            text: "Lightning color?",
            options: ["Green", "White", "Purple"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 18,
            level: .medium,
            text: "Fruit with spiky skin?",
            options: ["Pineapple", "Plum", "Banana"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 19,
            level: .medium,
            text: "Where NOT to stand in a storm?",
            options: ["Home", "Under a tree", "Car"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 20,
            level: .medium,
            text: "Fruit that grows in summer?",
            options: ["Peach", "Orange", "Mandarin"],
            correctIndex: 0
        ),
        
        // LEVEL 3 (HARD) – 21...30
        QuizQuestion(
            id: 21,
            level: .hard,
            text: "What comes first?",
            options: ["Thunder", "Lightning", "Rain"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 22,
            level: .hard,
            text: "Juiciest fruit?",
            options: ["Watermelon", "Banana", "Apple"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 23,
            level: .hard,
            text: "Lightning is…",
            options: ["Fire", "Electricity", "Wind"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 24,
            level: .hard,
            text: "Fruit with seeds inside?",
            options: ["Apple", "Plum", "Cherry"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 25,
            level: .hard,
            text: "Safest place in a storm?",
            options: ["Under a tree", "Field", "House"],
            correctIndex: 2
        ),
        QuizQuestion(
            id: 26,
            level: .hard,
            text: "Tropical fruit?",
            options: ["Apple", "Mango", "Pear"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 27,
            level: .hard,
            text: "Dried fruit?",
            options: ["Raisin", "Watermelon", "Orange"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 28,
            level: .hard,
            text: "Lightning can hit a…",
            options: ["Cloud", "Tree", "Bird"],
            correctIndex: 1
        ),
        QuizQuestion(
            id: 29,
            level: .hard,
            text: "Fruit with thick skin?",
            options: ["Pineapple", "Cherry", "Strawberry"],
            correctIndex: 0
        ),
        QuizQuestion(
            id: 30,
            level: .hard,
            text: "What to do in a storm?",
            options: ["Run", "Swim", "Hide"],
            correctIndex: 2
        )
    ]
    
    static func questions(for level: QuizLevel) -> [QuizQuestion] {
        allQuestions.filter { $0.level == level }
    }
}

