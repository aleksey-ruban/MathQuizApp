//
//  ContentView.swift
//  MathQuiz
//
//  Created by Aleksey Ruban on 22.12.2025.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            ThemesView()
            .tabItem {
                Image(systemName: "book.fill")
                Text("Темы")
            }
            .tag(0)
            
            ProfileView()
            .tabItem {
                Image(systemName: "person.fill")
                Text("Профиль")
            }
            .tag(1)
        }
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
