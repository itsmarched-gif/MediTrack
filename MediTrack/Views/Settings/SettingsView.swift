//
//  SettingsView.swift
//  MediTrack
//
//  Accessibility and notification settings.
//

import SwiftUI
import SwiftData

struct SettingsView: View {

    // persisted using @AppStorage so they survive app restarts
    @AppStorage("largeTextEnabled") private var largeTextEnabled = false
    @AppStorage("highContrastEnabled") private var highContrastEnabled = false
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true

    @Query(filter: #Predicate<Medication> { $0.isActive })
    private var medications: [Medication]

    var body: some View {
        NavigationStack {
            Form {
                Section("Accessibility") {
                    Toggle("Large Text", isOn: $largeTextEnabled)
                    Toggle("High Contrast", isOn: $highContrastEnabled)
                }

                Section("Notifications") {
                    Toggle("Enable Reminders", isOn: $notificationsEnabled)
                        .onChange(of: notificationsEnabled) { _, isOn in
                            if isOn {
                                NotificationManager.shared.rescheduleAll(for: medications)
                            } else {
                                NotificationManager.shared.cancelAllNotifications()
                            }
                        }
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
