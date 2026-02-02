//
//  AchievementsStore.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import Foundation
import Combine

final class AchievementsStore: ObservableObject {
    static let shared = AchievementsStore()
    
    private let key = "unlockedAchievements"
    
    @Published private(set) var unlockedIds: Set<String> = []
    
    private init() {
        load()
    }
    
    func unlock(_ id: String) {
        guard unlockedIds.insert(id).inserted else { return }
        save()
    }
    
    func isUnlocked(_ id: String) -> Bool {
        unlockedIds.contains(id)
    }
    
    func reset() {
        unlockedIds = []
        save()
    }
    
    private func load() {
        if let array = UserDefaults.standard.stringArray(forKey: key) {
            unlockedIds = Set(array)
        }
    }
    
    private func save() {
        UserDefaults.standard.set(Array(unlockedIds), forKey: key)
    }
}

enum AchievementDefinition {
    static let all: [(id: String, title: String)] = [
        ("ach1", "Quiz: Level Easy"),
        ("ach2", "Quiz: Level Medium"),
        ("ach3", "Quiz: Level Hard"),
        ("ach4", "Match: Grid 2×2"),
        ("ach5", "Match: Grid 3×3"),
        ("ach6", "Match: Grid 3×4"),
        ("ach7", "Fruit Catch: 100 pts"),
        ("ach8", "Fruit Catch: 200 pts"),
        ("ach9", "Fruit Catch: 300 pts")
    ]
}
