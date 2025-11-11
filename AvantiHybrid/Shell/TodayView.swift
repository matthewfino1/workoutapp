import SwiftUI

struct TodayView: View {
    var body: some View {
        ScrollView { VStack(spacing: 16) {
            AvantiCard { VStack(alignment: .leading, spacing: 8) {
                Design.title("Today")
                Text("Start your planned Run and Lift. Fuel to Perform is ready.").foregroundColor(Design.textDim)
                HStack { Button("Start Run") { Haptics.tap() }.buttonStyle(PrimaryButtonStyle())
                        Button("Start Lift") { Haptics.tap() }.buttonStyle(SecondaryButtonStyle()) }
            }}
            AvantiCard { VStack(alignment: .leading, spacing: 8) {
                Text("Fuel to Perform").font(.headline)
                Text("Pre‑Run: 40g carbs, 10g protein • Post‑Lift: 35g protein, 60g carbs").foregroundColor(Design.textDim)
                Button("See Meal Cards") { Haptics.tap() }.buttonStyle(PrimaryButtonStyle())
            }}
        }.padding(Design.pad) }.bg()
    }
}
