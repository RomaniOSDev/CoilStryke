//
//  AchievemetsViewModel.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import SwiftUI
import Combine

final class AchievemetsViewModel: ObservableObject {
    @Published var achievements: [Achievement] = []
    
    private let store = AchievementsStore.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        store.$unlockedIds
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.reload()
            }
            .store(in: &cancellables)
        reload()
    }
    
    func reload() {
        achievements = AchievementDefinition.all.map { item in
            Achievement(
                id: item.id,
                name: item.title,
                imageName: item.id,
                isUnlocked: store.isUnlocked(item.id)
            )
        }
    }
}

struct Achievement: Identifiable {
    let id: String
    let name: String
    let imageName: String
    let isUnlocked: Bool
}
