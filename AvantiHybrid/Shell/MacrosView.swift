import SwiftUI

struct MacrosView: View {
    @State private var showScanner = false
    @State private var lastScan: String = ""

    var body: some View {
        ScrollView { VStack(spacing: 16) {
            AvantiCard { VStack(alignment: .leading, spacing: 8) {
                Text("Log Nutrition").font(.headline)
                Text("Scan barcodes or labels. Add custom foods. Syncs with Apple Health.").foregroundColor(Design.textDim)
                HStack {
                    Button("Scan Barcode") { Haptics.tap(); showScanner = true }.buttonStyle(PrimaryButtonStyle())
                    Button("AI Food Scan") { /* future: label/plate OCR */ }.buttonStyle(SecondaryButtonStyle())
                }
            }}
            if !lastScan.isEmpty { AvantiCard { Text("Last scan: \(lastScan)") } }
            AvantiCard { Text("Today: 1,240 kcal • 110P / 150C / 30F") }
        }.padding(Design.pad) }.bg()
        .sheet(isPresented: $showScanner) {
            BarcodeScannerView(symbologies: [.ean13, .ean8, .upce, .code128]) { result in
                switch result {
                case .barcode(let value): lastScan = value
                case .text(let t): lastScan = t
                }
                // TODO: lookup via FDCService and present add‑food sheet
            }
        }
    }
}
