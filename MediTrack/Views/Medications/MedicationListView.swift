//
//  MedicationListView.swift
//  MediTrack
//
//  Shows all saved medications with an option to add new ones.
//

import SwiftUI
import SwiftData

struct MedicationListView: View {

    @Query private var medications: [Medication]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAddForm = false
    @State private var medicationToEdit: Medication?

    var body: some View {
        NavigationStack {
            Group {
                if medications.isEmpty {
                    ContentUnavailableView(
                        "No Medications",
                        systemImage: "pill.fill",
                        description: Text("Tap the + button to add your first medication.")
                    )
                } else {
                    List {
                        ForEach(medications) { medication in
                            Button {
                                medicationToEdit = medication
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(medication.name)
                                        .font(.headline)

                                    Text("\(medication.dosage) — \(medication.frequency)")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .tint(.primary)
                        }
                        .onDelete(perform: deleteMedications)
                    }
                }
            }
            .navigationTitle("Medications")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddForm) {
                MedicationFormView()
            }
            .sheet(item: $medicationToEdit) { medication in
                MedicationFormView(medicationToEdit: medication)
            }
        }
    }
    // deletes medications at the given positions
    private func deleteMedications(at offsets: IndexSet) {
        for index in offsets {
            // cancel the notification before deleting
            NotificationManager.shared.cancelNotification(for: medications[index])
            modelContext.delete(medications[index])
        }
    }
}

#Preview {
    MedicationListView()
        .modelContainer(for: Medication.self, inMemory: true)
}
