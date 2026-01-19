//
//  ThemeProgressRow.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import SwiftUI

struct ThemeProgressRow: View {
    let themeId: String
    let title: String
    let icon: String
    let correct: Int
    let total: Int
    
    private var progress: Double {
        total > 0 ? Double(correct) / Double(total) : 0
    }
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Text("\(correct)/\(total)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Прогресс-бар
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: geometry.size.width, height: 8)
                        .cornerRadius(4)
                    
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [.green, .blue],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * progress, height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(width: 120, height: 8)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}
