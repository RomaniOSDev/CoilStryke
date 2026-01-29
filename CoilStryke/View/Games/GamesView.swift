//
//  GamesView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 29.01.2026.
//

import SwiftUI

struct GamesView: View {
    @State private var tagTabView: Int = 0
    
    var body: some View {
        ZStack {
            Image(.backHome)
                .resizable()
                .ignoresSafeArea()
            Image(.backGames)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("Select game")
                    .foregroundStyle(.white)
                    .textCase(.uppercase)
                    .monospaced()
                    .font(.largeTitle)
                    .bold()
                Spacer()
                
                TabView(selection: $tagTabView) {
                    NavigationLink {
                        Text("Game 1")
                            .foregroundStyle(.white)
                            .font(.largeTitle)
                    } label: {
                        Image(.coilDuoButton)
                            .resizable()
                            .scaledToFit()
                    }
                    .tag(0)
                    
                    NavigationLink {
                        Text("Game 2")
                            .foregroundStyle(.white)
                            .font(.largeTitle)
                    } label: {
                        Image(.coilQuiz)
                            .resizable()
                            .scaledToFit()
                    }
                    .tag(1)
                    
                    NavigationLink {
                        Text("Game 3")
                            .foregroundStyle(.white)
                            .font(.largeTitle)
                    } label: {
                        Image(.coilCathButton)
                            .resizable()
                            .scaledToFit()
                    }
                    .tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: tagTabView)
                
                HStack(spacing: 20) {
                    Button {
                        if tagTabView > 0 {
                            tagTabView -= 1
                        }
                    } label: {
                        Image(.backBtn)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    .disabled(tagTabView == 0)
                    .opacity(tagTabView == 0 ? 0 : 1)
                    
                    Spacer()
                    
                    Button {
                        if tagTabView < 2 {
                            tagTabView += 1
                        }
                    } label: {
                        Image(.nextBTN)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    .disabled(tagTabView == 2)
                    .opacity(tagTabView == 2 ? 0 : 1)
                }.padding()
                
               Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    GamesView()
}
