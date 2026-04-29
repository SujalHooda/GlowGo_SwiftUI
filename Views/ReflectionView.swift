//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct ReflectionView: View {
    
    @State private var selectedMood: Mood? = nil
    
    enum Mood {
        case glow, balanced, reset
    }
    
    var body: some View {
        
        ZStack {
            
            // MARK: - Background Image
            Image("reflection_bg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            // MARK: - Soft White Overlay
            LinearGradient(
                colors: [
                    Color.white.opacity(0.85),
                    Color.white.opacity(0.65)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                
                Spacer()
                
                // MARK: - Title
                Text("Today's Reflection ✨")
                    .font(.system(size: 28, weight: .bold))
                
                Text("How’s your skin feeling?")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.top, 4)
                
                Spacer()
                
                // MARK: - Centered Emoji Buttons
                HStack(spacing: 35) {
                    
                    MoodCircle(
                        emoji: "🌟",
                        isSelected: selectedMood == .glow
                    ) {
                        selectedMood = .glow
                    }
                    
                    MoodCircle(
                        emoji: "💧",
                        isSelected: selectedMood == .balanced
                    ) {
                        selectedMood = .balanced
                    }
                    
                    MoodCircle(
                        emoji: "🌿",
                        isSelected: selectedMood == .reset
                    ) {
                        selectedMood = .reset
                    }
                }
                
                Spacer()
                
                // MARK: - Feedback Message
                if let mood = selectedMood {
                    Text(feedback(for: mood))
                        .font(.headline)
                        .foregroundColor(Color.teal)
                        .multilineTextAlignment(.center)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.teal.opacity(0.1))
                        )
                        .padding(.horizontal)
                        .transition(.opacity.combined(with: .scale))
                }
                
                Spacer()
            }
            .padding()
        }
        .animation(.easeInOut(duration: 0.25), value: selectedMood)
    }
    
    // MARK: - Feedback Text
    func feedback(for mood: Mood) -> String {
        switch mood {
        case .glow:
            return "Your skin is glowing beautifully ✨ Keep shining!"
        case .balanced:
            return "Hydrated and balanced 💧 Consistency is working!"
        case .reset:
            return "Healing mode activated 🌿 Be gentle with your skin."
        }
    }
}


// MARK: - Emoji Circle Button (With Bounce)
struct MoodCircle: View {
    
    var emoji: String
    var isSelected: Bool
    var action: () -> Void
    
    @State private var bounce = false
    
    var body: some View {
        Button {
            
            action()
            
            bounce = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                bounce = false
            }
            
        } label: {
            Text(emoji)
                .font(.system(size: 44))   // slightly larger for aesthetic balance
                .scaleEffect(bounce ? 1.25 : 1.0)
                .animation(
                    .spring(response: 0.3, dampingFraction: 0.4),
                    value: bounce
                )
                .frame(width: 90, height: 90)
                .background(
                    Circle()
                        .fill(isSelected ? Color.teal.opacity(0.15) : Color(.systemGray6))
                )
                .overlay(
                    Circle()
                        .stroke(isSelected ? Color.teal : Color.clear, lineWidth: 2)
                )
                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
        }
    }
}

#Preview {
    ReflectionView()
}
