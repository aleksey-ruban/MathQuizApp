//
//  ProfileView.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import SwiftUI

struct ProfileView: View {
    
    @AppStorage("theme_correct_arithmetic") private var correctArithmetic = 0
    @AppStorage("theme_total_arithmetic") private var totalArithmetic = 0
    @AppStorage("theme_correct_equations") private var correctEquations = 0
    @AppStorage("theme_total_equations") private var totalEquations = 0
    @AppStorage("theme_correct_fractions") private var correctFractions = 0
    @AppStorage("theme_total_fractions") private var totalFractions = 0
    @AppStorage("theme_correct_geometry") private var correctGeometry = 0
    @AppStorage("theme_total_geometry") private var totalGeometry = 0
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 30) {
                    // Общий счёт
                    VStack(spacing: 10) {
                        Text("Всего очков")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("\(totalScore)")
                            .font(.system(size: 60, weight: .black, design: .rounded))
                            .foregroundColor(.blue)
                        
                        Text("\(themesStats().totalCorrect)/\(themesStats().totalQuestions)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(20)
                    
                    // Статистика по темам
                    VStack(spacing: 20) {
                        Text("Прогресс по темам")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        ForEach(Theme.mockList()) { theme in
                            ThemeProgressRow(
                                themeId: theme.id,
                                title: theme.title,
                                icon: theme.icon,
                                correct: correctCount(for: theme.id),
                                total: totalCount(for: theme.id)
                            )
                        }
                    }
                }
                .padding()
            }
                .navigationTitle("Профиль")
        }
    }
    
    private func correctCount(for themeId: String) -> Int {
        switch themeId {
        case "arithmetic": return correctArithmetic
        case "equations": return correctEquations
        case "fractions": return correctFractions
        case "geometry": return correctGeometry
        default: return 0
        }
    }
    
    private func totalCount(for themeId: String) -> Int {
        switch themeId {
        case "arithmetic": return totalArithmetic
        case "equations": return totalEquations
        case "fractions": return totalFractions
        case "geometry": return totalGeometry
        default: return 0
        }
    }
    
    private func themesStats() -> (totalCorrect: Int, totalQuestions: Int) {
        let corrects = [correctArithmetic, correctEquations, correctFractions, correctGeometry]
        let totals = [totalArithmetic, totalEquations, totalFractions, totalGeometry]
        return (corrects.reduce(0, +), totals.reduce(0, +))
    }
    
    private var totalScore: Int {
        [correctArithmetic, correctEquations, correctFractions, correctGeometry]
            .reduce(0, +)
    }
}
