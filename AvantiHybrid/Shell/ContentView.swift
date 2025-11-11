import SwiftUI

struct ContentView: View {
    @State private var tab = 0
    var body: some View {
        NavigationStack {
            ZStack { Design.bg.ignoresSafeArea(); tabs }
            .toolbar { ToolbarItem(placement: .topBarTrailing) { NavigationLink(destination: SettingsView()) { Image(systemName: "gearshape.fill").font(.title3) } } }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    private var tabs: some View {
        TabView(selection: $tab) {
            TodayView().tabItem { Label("Today", systemImage: "sparkles") }.tag(0)
            LiftView().tabItem { Label("Lift", systemImage: "dumbbell.fill") }.tag(1)
            RunView().tabItem { Label("Run", systemImage: "figure.run") }.tag(2)
            MacrosView().tabItem { Label("Macros", systemImage: "fork.knife") }.tag(3)
            StatsView().tabItem { Label("Stats", systemImage: "chart.line.uptrend.xyaxis") }.tag(4)
            ProgramsView().tabItem { Label("Programs", systemImage: "list.bullet.rectangle.fill") }.tag(5)
        }.tint(Design.accent)
    }
    private var title: String { ["Today","Lift","Run","Macros","Stats","Programs"][min(max(tab,0),5)] }
}
