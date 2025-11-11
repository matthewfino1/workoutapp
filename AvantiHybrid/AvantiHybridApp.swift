import SwiftUI

@main
struct AvantiHybridApp: App {
    init() {
        // Global appearance tweaks
        UITabBar.appearance().isTranslucent = false
    }
    var body: some Scene {
        WindowGroup { ContentView().tint(Design.accent) }
    }
}
