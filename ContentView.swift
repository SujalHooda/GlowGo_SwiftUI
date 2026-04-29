import SwiftUI

struct ContentView: View {
    @AppStorage("isOnboarded") var isOnboarded: Bool = false

    var body: some View {
        if isOnboarded {
            MainTabView()
        } else {
            OnboardingView()
        }
    }
}

#Preview {
    ContentView()
}

