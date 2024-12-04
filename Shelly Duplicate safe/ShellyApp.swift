//
//  ShellyApp.swift
//  Shelly
//
//  Created by Daniel Moreno on 10/27/24.
//

import SwiftUI
import SwiftData

@main
struct ShellyApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            ChecklistItem.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
