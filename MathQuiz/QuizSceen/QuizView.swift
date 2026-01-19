//
//  QuizView.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import SwiftUI

struct QuizView: View {

    @State private var model: QuizViewModel
    @Environment(\.dismiss) private var dismiss

    init(theme: Theme) {
        _model = State(initialValue: QuizViewModel(theme: theme))
    }

    var body: some View {
        VStack(spacing: 24) {

            header

            if let question = model.question {
                Text(question.text)
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                options(question)
            }

            Spacer()

            controls
        }
        .padding()
        .navigationBarBackButtonHidden()
    }
}

private extension QuizView {

    var header: some View {
        HStack {
            Button("Назад") {
                dismiss()
            }
            .font(.headline)
            .foregroundColor(.blue)

            Spacer()

            VStack {
                Text("Тема: \(model.theme.title)")
                    .font(.headline)

                Text("Счёт: \(model.score)/\(model.total)")
                    .font(.title2)
                    .fontWeight(.bold)
            }
        }
    }
}

private extension QuizView {

    func options(_ question: QuizQuestion) -> some View {
        VStack(spacing: 15) {
            ForEach(question.options.indices, id: \.self) { index in
                Button {
                    if !model.showResult {
                        model.selectedIndex = index
                    }
                } label: {
                    Text(question.options[index])
                        .font(.title2)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity, maxHeight: 60)
                        .background(optionBackground(for: index))
                        .foregroundColor(model.selectedIndex == index ? .black : .primary)
                        .cornerRadius(15)
                }
            }
        }
    }

    func optionBackground(for index: Int) -> Color {
        guard model.selectedIndex == index else {
            return Color.blue.opacity(0.2)
        }

        if model.showResult {
            return model.isCorrect ? .green : .red
        } else {
            return .yellow
        }
    }
}

private extension QuizView {

    var controls: some View {
        VStack(spacing: 15) {

            if !model.showResult {
                Button("Проверить") {
                    model.checkAnswer()
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(15)
                .font(.headline)
                .disabled(model.selectedIndex == -1)

            } else {
                Text(model.feedback)
                    .font(.title2)
                    .foregroundColor(model.isCorrect ? .green : .red)
                    .fontWeight(.semibold)
                    .padding(.bottom, 4)

                Button("Новый вопрос") {
                    model.nextQuestion()
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(15)
                .font(.headline)
            }
        }
    }
}

#Preview {
    NavigationStack {
        QuizView(theme: Theme.mockList().first!)
    }
}
