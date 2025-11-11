import SwiftUI
import VisionKit

struct BarcodeScannerView: UIViewControllerRepresentable {
    enum ScanResult { case barcode(String), text(String) }
    var symbologies: Set<DataScannerViewController.RecognizedDataType.Barcode.Symbology> = [.ean13]
    var onResult: (ScanResult) -> Void

    func makeUIViewController(context: Context) -> DataScannerViewController {
        let controller = DataScannerViewController(
            recognizedDataTypes: [ .barcode(symbologies: symbologies), .text(languages: ["en"]) ],
            qualityLevel: .balanced,
            recognizesMultipleItems: false,
            isHighFrameRateTrackingEnabled: true,
            isPinchToZoomEnabled: true,
            isGuidanceEnabled: true,
            isHighlightingEnabled: true
        )
        controller.delegate = context.coordinator
        return controller
    }

    func updateUIViewController(_ controller: DataScannerViewController, context: Context) { try? controller.startScanning() }
    func makeCoordinator() -> Coordinator { Coordinator(onResult: onResult) }

    final class Coordinator: NSObject, DataScannerViewControllerDelegate {
        let onResult: (ScanResult) -> Void
        init(onResult: @escaping (ScanResult) -> Void) { self.onResult = onResult }
        func dataScanner(_ dataScanner: DataScannerViewController, didTapOn item: RecognizedItem) {
            switch item {
            case .barcode(let code): onResult(.barcode(code.payloadStringValue ?? ""))
            case .text(let text): onResult(.text(text.transcript))
            @unknown default: break
            }
        }
    }
}
