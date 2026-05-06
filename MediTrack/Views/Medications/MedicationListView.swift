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
    @State private var showingAddForm = false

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
                            VStack(alignment: .leading, spacing: 4) {
                                Text(medication.name)
                                    .font(.headline)

                                Text("\(medication.dosage) — \(medication.frequency)")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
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
        }
    }
}

#Preview {
    MedicationListView()
        .modelContainer(for: Medication.self, inMemory: true)
}
