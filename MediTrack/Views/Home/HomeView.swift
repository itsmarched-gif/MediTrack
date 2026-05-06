//
//  HomeView.swift
//  MediTrack
//
//  Dashboard showing today's medications with take/skip buttons.
//

import SwiftUI
import SwiftData
import UserNotifications

struct HomeView: View {

    // fetch all active medications from the database
    @Query(filter: #Predicate<Medication> { $0.isActive })
    private var medications: [Medication]

    @Environment(\.modelContext) private var modelContext
    @State private var notificationsDenied = false

    var body: some View {
        NavigationStack {
            Group {
                if medications.isEmpty {
                    ContentUnavailableView(
                        "No Medications",
                        systemImage: "pill.fill",
                        description: Text("Add a medication from the Medications tab to get started.")
                    )
                } else {
                    List {
                        // warn the user if notifications are turned off
                        if notificationsDenied {
                            Section {
                                Button {
                                    // opens MediTrack's notification settings directly
                                    if let url = URL(string: UIApplication.openSettingsURLString) {
                                        UIApplication.shared.open(url)
                                    }
                                } label: {
                                    Label("Notifications are disabled, Tap here to enable them.", systemImage: "bell.slash.fill")
                                        .font(.subheadline)
                                        .foregroundStyle(.orange)
                                }
                            }
                        }

                        ForEach(medications) { medication in
                            medicationCard(for: medication)
                        }
                    }
                }
            }
            .navigationTitle("Today")
            // check notification permission when the screen appears
            .onAppear(perform: checkNotificationStatus)
            // re-check when the user comes back from Settings
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
                checkNotificationStatus()
            }
        }
    }

    // builds a card for each medication with take/skip buttons
    private func medicationCard(for medication: Medication) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(medication.name)
                        .font(.headline)

                    Text(medication.dosage)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                // show the reminder time
                Text(medication.reminderTime, format: .dateTime.hour().minute())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            // check if a dose has already been logged today
            if let todayRecord = todayRecord(for: medication) {
                HStack {
                    Image(systemName: todayRecord.wasTaken ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundStyle(todayRecord.wasTaken ? .green : .orange)
                    Text(todayRecord.wasTaken ? "Taken" : "Skipped")
                        .font(.subheadline)
                        .foregroundStyle(todayRecord.wasTaken ? .green : .orange)
                }
            } else {
                // no record yet today, show take/skip buttons
                HStack(spacing: 12) {
                    Button {
                        logDose(for: medication, taken: true)
                    } label: {
                        Label("Take", systemImage: "checkmark")
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)

                    Button {
                        logDose(for: medication, taken: false)
                    } label: {
                        Label("Skip", systemImage: "xmark")
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(.orange)
                }
            }
        }
        .padding(.vertical, 4)
    }

    // checks if there's already a dose record for today
    private func todayRecord(for medication: Medication) -> DoseRecord? {
        let calendar = Calendar.current
        return medication.doseRecords.first { record in
            calendar.isDateInToday(record.date)
        }
    }

    // creates a new dose record and links it to the medication
    private func logDose(for medication: Medication, taken: Bool) {
        let record = DoseRecord(date: Date(), wasTaken: taken, medication: medication)
        modelContext.insert(record)
    }

    // checks if the user has denied notification permissions
    private func checkNotificationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                notificationsDenied = settings.authorizationStatus == .denied
            }
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: Medication.self, inMemory: true)
}
