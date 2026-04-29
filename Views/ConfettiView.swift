//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct ConfettiView: View {
    @State private var animate = false

    let colors: [Color] = [
        .red, .blue, .green, .yellow, .purple, .pink, .orange
    ]

    struct ConfettiPiece: Identifiable {
        let id = UUID()
        let x: CGFloat
        let delay: Double
        let size: CGFloat
        let color: Color
    }

    var pieces: [ConfettiPiece] = (0..<30).map { _ in
        ConfettiPiece(
            x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
            delay: Double.random(in: 0...0.5),
            size: CGFloat.random(in: 6...10),
            color: [.red,.blue,.green,.yellow,.purple,.pink,.orange].randomElement()!
        )
    }

    var body: some View {
        ZStack {
            ForEach(pieces) { piece in
                Circle()
                    .fill(piece.color)
                    .frame(width: piece.size, height: piece.size)
                    .position(
                        x: piece.x,
                        y: animate ? UIScreen.main.bounds.height + 50 : -20
                    )
                    .animation(
                        .easeIn(duration: 1.5)
                        .delay(piece.delay),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    ConfettiView()
}
