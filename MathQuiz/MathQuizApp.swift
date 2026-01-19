//
//  MathQuizApp.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import SwiftUI
import CoreData

@main
struct MathQuizApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
