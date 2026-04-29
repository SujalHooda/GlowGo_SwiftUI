//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct OnboardingView: View {

    @State private var skinType = "Oily"
    @State private var concern = "Acne"

    @AppStorage("streak") var streak: Int = 0
    @AppStorage("skinType") var savedSkinType: String = ""
    @AppStorage("concern") var savedConcern: String = ""
    @AppStorage("isOnboarded") var isOnboarded: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {

                // 🌿 Soft gradient background
                LinearGradient(
                    colors: [Color(hex:"#F9FAF7"), .white],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 45) {

                        // MARK: - Title
                        VStack(spacing: 8) {
                            Image(systemName: "leaf.fill")
                                .font(.system(size: 40))
                                .foregroundColor(Color(hex:"#4CBFA6"))

                            Text("Let's know your skin 🌱")
                                .font(.title.bold())
                        }

                        // MARK: - Skin Type Card
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Your Skin Type")
                                .font(.headline)

                            Picker("", selection: $skinType) {
                                Text("Oily").tag("Oily")
                                Text("Dry").tag("Dry")
                                Text("Combo").tag("Combo")
                            }
                            .pickerStyle(.segmented)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                        .shadow(radius: 2)

                        // MARK: - Concern Card
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Your Main Concern")
                                .font(.headline)

                            Picker("", selection: $concern) {
                                Text("Acne").tag("Acne")
                                Text("Dryness").tag("Dryness")
                                Text("Tan").tag("Tan")
                            }
                            .pickerStyle(.segmented)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(18)
                        .shadow(radius: 2)

                        // MARK: - Start Button
                        Button {
                            savedSkinType = skinType
                            savedConcern = concern
                            streak = 0

                            UIImpactFeedbackGenerator(style: .medium).impactOccurred()

                            NotificationManager.shared.requestPermission()
                            NotificationManager.shared.scheduleMorning()
                            NotificationManager.shared.scheduleNight()

                            isOnboarded = true
                        } label: {
                            Text("Start My Glow Routine ✨")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color(hex:"#4CBFA6"))
                                .cornerRadius(16)
                                .shadow(color: Color(hex:"#4CBFA6").opacity(0.4), radius: 8)
                        }
                        .padding(.top)
                    }
                    .padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    OnboardingView()
        .defaultAppStorage(UserDefaults(suiteName: "Preview")!)
}
