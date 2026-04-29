//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import Foundation
import UserNotifications

@MainActor
class NotificationManager {

    static let shared = NotificationManager()

    private init() {}

    func requestPermission() {
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    func scheduleMorning() {
        let content = UNMutableNotificationContent()
        content.title = "GlowGo ☀️"
        content.body = "Quick skincare before class!"

        var date = DateComponents()
        date.hour = 8
        date.minute = 0

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: date,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "morning",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    func scheduleNight() {
        let content = UNMutableNotificationContent()
        content.title = "GlowGo 🌙"
        content.body = "Night reset for your skin!"

        var date = DateComponents()
        date.hour = 21
        date.minute = 0

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: date,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "night",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    func cancelAll() {
        UNUserNotificationCenter.current()
            .removeAllPendingNotificationRequests()
    }
}
