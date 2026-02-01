//
//  AchievemetsViewModel.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import SwiftUI
import Combine

final class AchievemetsViewModel: Observable {
    @Published var achievements: [Achievement] = []
}

struct Achievement {
    let name: String
    let description: String
    let image: ImageResource
}
