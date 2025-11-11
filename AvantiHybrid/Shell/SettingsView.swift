import SwiftUI

struct SettingsView: View {
    @AppStorage("units_weight") private var unitsWeight: String = "lb"
    @AppStorage("units_distance") private var unitsDistance: String = "mi"
    @AppStorage("appearance_high_contrast") private var highContrast = false

    var body: some View {
        Form {
            Section("Units") {
                Picker("Weight", selection: $unitsWeight) { Text("Pounds").tag("lb"); Text("Kilograms").tag("kg") }
                Picker("Distance", selection: $unitsDistance) { Text("Miles").tag("mi"); Text("Kilometers").tag("km") }
            }
            Section("Appearance") { Toggle("High Contrast Buttons", isOn: $highContrast) }
            Section("Privacy") { Text("Health and Camera access are used for your logging and analytics only.").foregroundColor(Design.textDim) }
        }
        .scrollContentBackground(.hidden)
        .background(Design.bg)
        .tint(Design.accent)
        .navigationTitle("Settings")
    }
}
