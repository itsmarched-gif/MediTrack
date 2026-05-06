//
//  Medication.swift
//  MediTrack
//
//  Stores info about a medication the user is tracking.
//

import Foundation
import SwiftData

// @Model makes SwiftData store this class in the local database
@Model
final class Medication {

    var name: String
    var dosage: String
    var frequency: String
    var reminderTime: Date
    var notes: String
    var dateAdded: Date
    var isActive: Bool

    // used to cancel/update the notification later
    var notificationID: String

    // if a medication is deleted, delete its dose records too
    @Relationship(deleteRule: .cascade)
    var doseRecords: [DoseRecord]

    init(
        name: String,
        dosage: String,
        frequency: String = "Daily",
        reminderTime: Date = Date(),
        notes: String = "",
        dateAdded: Date = Date(),
        isActive: Bool = true,
        notificationID: String = UUID().uuidString,
        doseRecords: [DoseRecord] = []
    ) {
        self.name = name
        self.dosage = dosage
        self.frequency = frequency
        self.reminderTime = reminderTime
        self.notes = notes
        self.dateAdded = dateAdded
        self.isActive = isActive
        self.notificationID = notificationID
        self.doseRecords = doseRecords
    }
}
