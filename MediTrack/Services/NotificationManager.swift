//
//  NotificationManager.swift
//  MediTrack
//
//  Handles scheduling and cancelling local notifications.
//

import Foundation
import UserNotifications

class NotificationManager {

    static let shared = NotificationManager()

    private let centre = UNUserNotificationCenter.current()

    // asks the user for permission to send notifications
    func requestPermission() {
        centre.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification permission error: \(error)")
            }
        }
    }

    // schedules a daily notification for a medication at its reminder time
    func scheduleNotification(for medication: Medication) {
        let content = UNMutableNotificationContent()
        content.title = "Time to take your medication"
        content.body = "\(medication.name) — \(medication.dosage)"
        content.sound = .default

        // extract hour and minute from the reminder time
        let components = Calendar.current.dateComponents([.hour, .minute], from: medication.reminderTime)

        // fire every day at that time
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)

        let request = UNNotificationRequest(
            identifier: medication.notificationID,
            content: content,
            trigger: trigger
        )

        centre.add(request) { error in
            if let error = error {
                print("Failed to schedule notification: \(error)")
            }
        }
    }

    // cancels the notification for a specific medication
    func cancelNotification(for medication: Medication) {
        centre.removePendingNotificationRequests(withIdentifiers: [medication.notificationID])
    }

    // cancels all pending notifications
    func cancelAllNotifications() {
        centre.removeAllPendingNotificationRequests()
    }

    // reschedules notifications for all active medications
    func rescheduleAll(for medications: [Medication]) {
        for medication in medications where medication.isActive {
            scheduleNotification(for: medication)
        }
    }
}
