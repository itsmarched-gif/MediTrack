//
//  MediTrackApp.swift
//  MediTrack
//
//  The main entry point for the app. Sets up SwiftData storage.
//

import SwiftUI
import SwiftData

@main
struct MediTrackApp: App {

    var sharedModelContainer: ModelContainer = {
        // tell SwiftData which models to store in the database
        let schema = Schema([
            Medication.self,
            DoseRecord.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    // ask for notification permission when the app starts
    init() {
        NotificationManager.shared.requestPermission()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // makes the database available to every view in the app
        .modelContainer(sharedModelContainer)
    }
}
