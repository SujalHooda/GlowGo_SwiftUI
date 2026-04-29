//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 18/02/26.
//

import SwiftUI

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r = Double((int >> 16) & 255) / 255
        let g = Double((int >> 8) & 255) / 255
        let b = Double(int & 255) / 255

        self.init(red: r, green: g, blue: b)
    }
}
