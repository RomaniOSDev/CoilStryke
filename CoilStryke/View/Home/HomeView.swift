//
//  HomeView.swift
//  CoilStryke
//
//  Created by Роман Главацкий on 29.01.2026.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack{
                Image(.backHome)
                    .resizable()
                    .ignoresSafeArea()
                VStack(spacing: 30){
                    Image(.labelHome)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                    
                    VStack{
                        NavigationLink {
                            //GamesView()
                        } label: {
                            Image(.image)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        }
                        NavigationLink {
                            //AchievmentView()
                        } label: {
                            Image(.image1)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .padding(.horizontal, 30)
                        }
                        NavigationLink {
                            //SettingsView()
                        } label: {
                            Image(.image2)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .padding(.horizontal, 50)
                        }

                    }
                }.padding()
            }
        }
    }
}

#Preview {
    HomeView()
}
