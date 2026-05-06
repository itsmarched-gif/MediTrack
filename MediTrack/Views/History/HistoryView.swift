//
//  HistoryView.swift
//  MediTrack
//
//  Shows a log of past doses taken and skipped.
//

import SwiftUI
import SwiftData

struct HistoryView: View {

    // fetch all dose records, newest first
    @Query(sort: \DoseRecord.date, order: .reverse)
    private var records: [DoseRecord]

    var body: some View {
        NavigationStack {
            Group {
                if records.isEmpty {
                    ContentUnavailableView(
                        "No History",
                        systemImage: "clock.fill",
                        description: Text("Your dose history will appear here after you take or skip a medication.")
                    )
                } else {
                    List {
                        ForEach(records) { record in
                            HStack {
                                Image(systemName: record.wasTaken ? "checkmark.circle.fill" : "xmark.circle.fill")
                                    .foregroundStyle(record.wasTaken ? .green : .orange)
                                    .font(.title3)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(record.medication?.name ?? "Unknown")
                                        .font(.headline)

                                    Text(record.wasTaken ? "Taken" : "Skipped")
                                        .font(.subheadline)
                                        .foregroundStyle(record.wasTaken ? .green : .orange)
                                }

                                Spacer()

                                VStack(alignment: .trailing, spacing: 4) {
                                    Text(record.date, format: .dateTime.day().month())
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    Text(record.date, format: .dateTime.hour().minute())
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("History")
        }
    }
}

#Preview {
    HistoryView()
        .modelContainer(for: DoseRecord.self, inMemory: true)
}
