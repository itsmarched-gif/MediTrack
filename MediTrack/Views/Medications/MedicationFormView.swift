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

    // form fields with default values
    @State private var name = ""
    @State private var dosage = ""
    @State private var frequency = "Daily"
    @State private var reminderTime = Date()
    @State private var notes = ""

    // frequency options for the picker
    private let frequencyOptions = ["Daily", "Twice a day", "Weekly", "As needed"]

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
            .navigationTitle("Add Medication")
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
        }
    }

    // creates a new medication and saves it to the database
    private func saveMedication() {
        let medication = Medication(
            name: name,
            dosage: dosage,
            frequency: frequency,
            reminderTime: reminderTime,
            notes: notes
        )
        modelContext.insert(medication)
        dismiss()
    }
}

#Preview {
    MedicationFormView()
        .modelContainer(for: Medication.self, inMemory: true)
}
