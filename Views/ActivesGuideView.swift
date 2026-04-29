//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct Active: Identifiable {
    let id = UUID()
    let name: String
    let benefit: String
    let detail: String
    let image: String // for later
}

struct ActivesGuideView: View {

    // Lifestyle Answers
    @State private var sleep = "Okay"
    @State private var water = "Medium"
    @State private var sun = "Moderate"

    // Onboarding Data
    @AppStorage("skinType") var skinType: String = "Oily"
    @AppStorage("concern") var concern: String = "Acne"

    // Scan States
    @State private var scanning = false
    @State private var showResult = false

    // Selected Active
    @State private var selectedActive: Active?

    var body: some View {
        ScrollView {
            VStack(spacing: 25) {

                Text("Your Habits 🌱")
                    .font(.title2.bold())

                questionBlock(
                    title: "How has your sleep been recently?",
                    selection: $sleep,
                    options: ["Poor","Okay","Good"]
                )

                questionBlock(
                    title: "How much water do you drink daily?",
                    selection: $water,
                    options: ["Low","Medium","High"]
                )

                questionBlock(
                    title: "How much sun exposure do you get?",
                    selection: $sun,
                    options: ["Low","Moderate","High"]
                )

                Button("✨ Start Glow Scan") {
                    showResult = false
                    scanning = true

                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        scanning = false
                        showResult = true
                    }
                }
                .buttonStyle(.borderedProminent)

                if scanning {
                    ProgressView("Analyzing...")
                }

                if showResult {

                    VStack(alignment: .leading, spacing: 15) {

                        Text("✨ Your Skin Insights")
                            .font(.headline)

                        Text(resultText())

                        Text("Recommended Actives")
                            .font(.headline)

                        ForEach(activeObjects()) { active in
                            ActiveCard(active: active)
                                .onTapGesture {
                                    selectedActive = active
                                }
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                }
            }
            .padding()
        }
        .sheet(item: $selectedActive) { active in
            ActiveDetailView(active: active)
        }
    }

    // MARK: - Question Block

    func questionBlock(title: String,
                       selection: Binding<String>,
                       options: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)

            Picker("", selection: selection) {
                ForEach(options, id:\.self) {
                    Text($0).tag($0)
                }
            }
            .pickerStyle(.segmented)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    // MARK: - Logic

    func resultText() -> String {
        var insights:[String] = []

        if skinType == "Oily" { insights.append("Oil-balancing care helps.") }
        if concern == "Acne" { insights.append("Gentle breakout care may help.") }
        if water == "Low" { insights.append("Your skin may be dehydrated.") }
        if sun == "High" { insights.append("Sun protection is important.") }
        if sleep == "Poor" { insights.append("Better sleep helps recovery.") }

        return insights.joined(separator:" ")
    }

    func activeObjects() -> [Active] {
        var list: [Active] = []

        // Acne concern
        if concern == "Acne" {
            list.append(Active(
                name: "Salicylic Acid",
                benefit: "Clears pores",
                detail: "A BHA that penetrates pores to reduce acne and blackheads.",
                image: "salicylic"
            ))

        }

        // Oily skin
        if skinType == "Oily" {
            list.append(Active(
                name: "Niacinamide",
                benefit: "Controls oil",
                detail: "Balances sebum, minimizes pores, and improves skin texture.",
                image: "niacinamide"
            ))
        }

        // Dehydration
        if water == "Low" {
            list.append(Active(
                name: "Hyaluronic Acid",
                benefit: "Deep hydration",
                detail: "Attracts moisture to keep skin plump and hydrated.",
                image: "hyaluronic"
            ))

        }

        // Sun exposure
        if sun == "High" {
            list.append(Active(
                name: "Vitamin C",
                benefit: "Brightens & protects",
                detail: "An antioxidant that helps fight sun damage and dullness.",
                image: "vitaminc"
            ))
        }


        return list
    }

}

struct ActiveCard: View {
    let active: Active

    var body: some View {
        HStack {

            // Image placeholder
            Image(systemName:"drop.fill")
                .font(.title2)
                .foregroundColor(.teal)
                .frame(width:40,height:40)
                .background(Color.teal.opacity(0.1))
                .cornerRadius(10)

            VStack(alignment:.leading) {
                Text(active.name).bold()
                Text(active.benefit)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(.white)
        .cornerRadius(14)
        .shadow(radius:2)
    }
}


struct ActiveDetailView: View {
    let active: Active

    var body: some View {
        ZStack {

            // Background Image
            Image(active.image)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            // Bottom Fade Only
            VStack {
                Spacer()

                LinearGradient(
                    colors: [
                        .clear,
                        .black.opacity(0.7)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 250)
            }
            .ignoresSafeArea()

            // Text Layer
            VStack {
                Spacer()

                VStack(spacing: 12) {

                    Text(active.name)
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Text(active.benefit)
                        .font(.headline)
                        .foregroundColor(.teal)

                    Text(active.detail)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white.opacity(0.9))
                        .padding(.horizontal, 30)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

#Preview{
    ActivesGuideView()
}
