//
//  SettingsView.swift
//  MediTrack
//
//  Accessibility and notification settings.
//

import SwiftUI

struct SettingsView: View {

    // persisted using @AppStorage so they survive app restarts
    @AppStorage("largeTextEnabled") private var largeTextEnabled = false
    @AppStorage("highContrastEnabled") private var highContrastEnabled = false
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true

    var body: some View {
        NavigationStack {
            Form {
                Section("Accessibility") {
                    Toggle("Large Text", isOn: $largeTextEnabled)
                    Toggle("High Contrast", isOn: $highContrastEnabled)
                }

                Section("Notifications") {
                    Toggle("Enable Reminders", isOn: $notificationsEnabled)
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
