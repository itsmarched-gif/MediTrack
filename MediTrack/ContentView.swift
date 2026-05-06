//
//  ContentView.swift
//  MediTrack
//
//  Main tab bar navigation for the app.
//

import SwiftUI
import SwiftData

struct ContentView: View {

    @AppStorage("largeTextEnabled") private var largeTextEnabled = false
    @AppStorage("highContrastEnabled") private var highContrastEnabled = false

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            MedicationListView()
                .tabItem {
                    Label("Medications", systemImage: "pill.fill")
                }

            HistoryView()
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        // apply large text across the whole app when toggled
        .dynamicTypeSize(largeTextEnabled ? .xxxLarge : .medium)
        // boost contrast across the whole app when toggled
        .tint(highContrastEnabled ? .primary : .accentColor)
        .fontWeight(highContrastEnabled ? .bold : .regular)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Medication.self, inMemory: true)
}
