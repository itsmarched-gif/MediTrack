//
//  MedicationFormView.swift
//  MediTrack
//
//  Form for adding or editing a medication.
//

import SwiftUI
import SwiftData

struct MedicationFormView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true

    // if editing, this holds the existing medication
    var medicationToEdit: Medication?

    // form fields with default values
    @State private var name = ""
    @State private var dosage = ""
    @State private var frequency = "Daily"
    @State private var reminderTime = Date()
    @State private var notes = ""

    // frequency options for the picker
    private let frequencyOptions = ["Daily", "Twice a day", "Weekly", "As needed"]

    // true when we're editing an existing medication
    private var isEditing: Bool { medicationToEdit != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section("Medication Details") {
                    TextField("Name", text: $name)
                    TextField("Dosage (e.g. 500mg)", text: $dosage)

                    Picker("Frequency", selection: $frequency) {
                        ForEach(frequencyOptions, id: \.self) { option in
                            Text(option)
                        }
                    }
                }

                Section("Reminder") {
                    DatePicker("Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                }

                Section("Notes") {
                    TextField("Optional notes", text: $notes, axis: .vertical)
                        .lineLimit(3...5)
                }
            }
            .navigationTitle(isEditing ? "Edit Medication" : "Add Medication")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveMedication()
                    }
                    .disabled(name.isEmpty || dosage.isEmpty)
                }
            }
            // pre-fill the form fields when editing
            .onAppear {
                if let med = medicationToEdit {
                    name = med.name
                    dosage = med.dosage
                    frequency = med.frequency
                    reminderTime = med.reminderTime
                    notes = med.notes
                }
            }
        }
    }

    private func saveMedication() {
        if let med = medicationToEdit {
            med.name = name
            med.dosage = dosage
            med.frequency = frequency
            med.reminderTime = reminderTime
            med.notes = notes
            // only schedule if notifications are enabled in settings
            if notificationsEnabled {
                NotificationManager.shared.scheduleNotification(for: med)
            }
        } else {
            let medication = Medication(
                name: name,
                dosage: dosage,
                frequency: frequency,
                reminderTime: reminderTime,
                notes: notes
            )
            modelContext.insert(medication)
            if notificationsEnabled {
                NotificationManager.shared.scheduleNotification(for: medication)
            }
        }
        dismiss()
    }
}

#Preview {
    MedicationFormView()
        .modelContainer(for: Medication.self, inMemory: true)
}
