//
//  Theme.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import Foundation

struct Theme: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let icon: String
}

extension Theme {
    enum Kind: String {
        case arithmetic
        case equations
        case fractions
        case geometry
    }

    var kind: Kind? {
        Kind(rawValue: id)
    }
}
