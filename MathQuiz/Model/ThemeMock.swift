//
//  ThemeMock.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import Foundation

extension Theme {
    static func mockList() -> [Theme] {
        return [
            Theme(id: "arithmetic", title: "Арифметика", description: "Операции с большими числами (1-100)", icon: "plusminus.circle"),
            Theme(id: "equations", title: "Уравнения", description: "Линейные уравнения типа 2x + 3 = 7", icon: "x.squareroot"),
            Theme(id: "fractions", title: "Дроби", description: "Сравнение и операции с дробями", icon: "divide.circle"),
            Theme(id: "geometry", title: "Геометрия", description: "Площади и периметры фигур", icon: "square.split.2x2")
        ]
    }
}
