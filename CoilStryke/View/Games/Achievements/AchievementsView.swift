//
//  AchievementsView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 02.02.2026.
//

import SwiftUI

struct AchievementsView: View {
    @State var viewModel = AchievemetsViewModel()
    var body: some View {
        ZStack{
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            
        }
    }
}

#Preview {
    AchievementsView()
}
