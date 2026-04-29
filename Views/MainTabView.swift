//
//  SwiftUIView.swift
//  GlowGo
//
//  Created by Student on 17/02/26.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            RoutineView()
                .tabItem {
                    Label("Home", systemImage: "sun.max")
                }

            ActivesGuideView()
                .tabItem {
                    Label("Learn", systemImage: "book")
                }

            ReflectionView()
                .tabItem {
                    Label("Check-in", systemImage: "face.smiling")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}

#Preview {
    MainTabView()
        .defaultAppStorage(UserDefaults(suiteName: "Preview")!)
}
