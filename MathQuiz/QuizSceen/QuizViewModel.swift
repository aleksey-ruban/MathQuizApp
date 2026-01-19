//
//  QuizViewModel.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 19.01.2026.
//

import Foundation
import Observation

@Observable
final class QuizViewModel {

    let theme: Theme

    private(set) var question: QuizQuestion?
    var selectedIndex: Int = -1
    var showResult = false
    var isCorrect = false
    var feedback = ""

    var score = 0
    var total = 0

    init(theme: Theme) {
        self.theme = theme
        loadStats()
        nextQuestion()
    }

    func nextQuestion() {
        question = QuestionGenerator.generate(for: theme)
        selectedIndex = -1
        showResult = false
        feedback = ""
    }

    func checkAnswer() {
        guard let question else { return }

        total += 1
        let userAnswer = question.options[selectedIndex]

        if userAnswer == question.correctAnswer {
            score += 1
            isCorrect = true
            feedback = "Правильно!"
        } else {
            isCorrect = false
            feedback = "Правильно: \(question.correctAnswer)"
        }

        showResult = true
        saveStats()
    }
}

private extension QuizViewModel {

    var correctKey: String { "correct_\(theme.id)" }
    var totalKey: String { "total_\(theme.id)" }

    func loadStats() {
        let d = UserDefaults.standard
        score = d.integer(forKey: correctKey)
        total = d.integer(forKey: totalKey)
    }

    func saveStats() {
        let d = UserDefaults.standard
        d.set(score, forKey: correctKey)
        d.set(total, forKey: totalKey)
    }
}
