//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct SettingsView: View {

    @AppStorage("streak") var streak: Int = 0
    @AppStorage("skinType") var skinType: String = ""
    @AppStorage("concern") var concern: String = ""
    @AppStorage("commute") var commute: String = ""
    @AppStorage("isOnboarded") var isOnboarded: Bool = true
    @AppStorage("remindersOn") var remindersOn: Bool = true

    @State private var showAlert = false

    var body: some View {
        Form {

            // MARK: - Progress
            Section("Progress") {
                Button("Reset Streak 🔥") {
                    streak = 0
                }
            }

            // MARK: - Profile
            Section("Profile") {
                Button("Redo Onboarding 🌱") {
                    showAlert = true
                }
                .foregroundColor(.red)
                .alert("Start Over?", isPresented: $showAlert) {
                    Button("Yes", role: .destructive) {
                        skinType = ""
                        concern = ""
                        commute = ""
                        isOnboarded = false
                    }
                } message: {
                    Text("This will erase your profile.")
                }
            }

            // MARK: - Reminders
            Section("Reminders") {
                Toggle("Daily Reminders", isOn: $remindersOn)
                    .onChange(of: remindersOn) { value in
                        if value {
                            NotificationManager.shared.requestPermission()
                            NotificationManager.shared.scheduleMorning()
                            NotificationManager.shared.scheduleNight()
                        } else {
                            NotificationManager.shared.cancelAll()
                        }
                    }
            }

            // MARK: - App Info
            Section("App") {
                Text("GlowGo v1.0")
                Text("Simple skincare for busy students 🌱")
                    .font(.footnote)
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    SettingsView()
        .defaultAppStorage(UserDefaults(suiteName: "Preview")!)
}
