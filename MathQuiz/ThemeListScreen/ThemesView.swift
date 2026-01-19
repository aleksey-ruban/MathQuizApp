//
//  ThemesView.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import SwiftUI

struct ThemesView: View {
    
    @State private var navigationPath = NavigationPath()
    
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Выбери тему для тренировки")
                        .font(.headline)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 20) {
                        ForEach(Theme.mockList()) { theme in
                            ThemeCard(theme: theme) {
                                navigationPath.append(theme.id)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Темы")
            .navigationDestination(for: String.self) { themeId in
                QuizView(
                    theme: Theme.mockList().first { $0.id == themeId } ?? Theme.mockList().first!
                )
            }
        }
    }
}
