//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct RoutineView: View {

    @AppStorage("streak") var streak: Int = 0

    @State private var morningDone = false
    @State private var nightDone = false
    @State private var showConfetti = false

    var body: some View {
        ZStack {

            // 🌿 Soft background
            LinearGradient(
                colors: [Color(hex:"#F9FAF7"), .white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 50) {

                // Title
                Text("Today's Glow ✨")
                    .font(.largeTitle.bold())
                    .foregroundColor(Color(hex:"#2C2C2C"))

                // MARK: - Routine Card
                VStack(spacing: 15) {

                    Toggle("Morning Routine ☀️", isOn: $morningDone)
                    Toggle("Night Routine 🌙", isOn: $nightDone)

                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(18)
                .shadow(radius: 3)

                // MARK: - Streak Card
                VStack(spacing: 10) {

                    Text("🔥 Glow Streak")
                        .font(.headline)

                    Text("\(streak) Days")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(Color(hex:"#4CBFA6"))
                        .contentTransition(.numericText())
                        .animation(.easeInOut, value: streak)

                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray6))
                .cornerRadius(18)
                .shadow(radius: 3)

                // MARK: - Complete Button
                Button {
                    if morningDone && nightDone {
                        streak += 1
                        showConfetti = true

                        // Haptic feedback
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()

                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            showConfetti = false
                        }
                    }
                } label: {
                    Text("Complete Day ✨")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(hex:"#4CBFA6"))
                        .cornerRadius(16)
                        .shadow(color: Color(hex:"#4CBFA6").opacity(0.4), radius: 8)
                }
                .scaleEffect((morningDone && nightDone) ? 1.05 : 1)
                .animation(.easeInOut, value: morningDone && nightDone)

                Spacer()
            }
            .padding()

            // Confetti overlay
            if showConfetti {
                ConfettiView()
            }
        }
    }
}

#Preview {
    RoutineView()
}
