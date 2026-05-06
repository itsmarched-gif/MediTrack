//
//  DoseRecord.swift
//  MediTrack
//
//  Logs each time the user takes or skips a dose.
//

import Foundation
import SwiftData

@Model
final class DoseRecord {

    var date: Date
    var wasTaken: Bool // true = taken, false = skipped

    // links back to the parent medication
    var medication: Medication?

    init(
        date: Date = Date(),
        wasTaken: Bool = true,
        medication: Medication? = nil
    ) {
        self.date = date
        self.wasTaken = wasTaken
        self.medication = medication
    }
}
