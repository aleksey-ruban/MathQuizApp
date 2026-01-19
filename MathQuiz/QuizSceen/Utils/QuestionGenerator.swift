//
//  QuestionGenerator.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 19.01.2026.
//

import Foundation

struct QuestionGenerator {

    static func generate(for theme: Theme) -> QuizQuestion {
        guard let kind = theme.kind else {
            fatalError("Unknown theme id: \(theme.id)")
        }

        return generate(for: kind)
    }

    private static func generate(for kind: Theme.Kind) -> QuizQuestion {
        switch kind {
        case .arithmetic:
            return arithmetic()
        case .equations:
            return equations()
        case .fractions:
            return fractions()
        case .geometry:
            return geometry()
        }
    }

    private static func arithmetic() -> QuizQuestion {
        var a = Int.random(in: 10...100)
        var b = Int.random(in: 10...100)
        let ops = ["+", "-", "×"]
        let op = ops.randomElement()!

        if op == "-" && a < b { swap(&a, &b) }

        let answer: Int = switch op {
        case "+": a + b
        case "-": a - b
        default: a * b
        }

        return numericQuestion(
            text: "\(a) \(op) \(b) = ?",
            correct: answer
        )
    }

    private static func equations() -> QuizQuestion {
        let a = Int.random(in: 1...5)
        let b = Int.random(in: 1...10)
        let x = Int.random(in: 1...10)
        let c = a * x + b

        return numericQuestion(
            text: "\(a)x + \(b) = \(c)",
            correct: x
        )
    }

    private static func fractions() -> QuizQuestion {
        let a = Int.random(in: 1...10)
        let b = Int.random(in: 2...10)
        let c = Int.random(in: 1...10)
        let d = Int.random(in: 2...10)

        let num = a * d + c * b
        let den = b * d

        let correct = "\(num)/\(den)"
        var options = [correct]

        while options.count < 4 {
            let wNum = Int.random(in: max(1, num-3)...num+3)
            let wDen = Int.random(in: max(1, den-3)...den+3)
            let wrong = "\(wNum)/\(wDen)"
            if !options.contains(wrong) {
                options.append(wrong)
            }
        }

        return QuizQuestion(
            text: "\(a)/\(b) + \(c)/\(d) = ?",
            correctAnswer: correct,
            options: options.shuffled()
        )
    }

    private static func geometry() -> QuizQuestion {
        let a = Int.random(in: 3...15)
        let b = Int.random(in: 3...15)

        return numericQuestion(
            text: "Площадь прямоугольника \(a)×\(b)",
            correct: a * b
        )
    }

    private static func numericQuestion(text: String, correct: Int) -> QuizQuestion {
        var options = [String(correct)]

        while options.count < 4 {
            let wrong = Int.random(in: max(1, correct-15)...correct+15)
            if !options.contains(String(wrong)) {
                options.append(String(wrong))
            }
        }

        return QuizQuestion(
            text: text,
            correctAnswer: String(correct),
            options: options.shuffled()
        )
    }
}
