import SwiftUI

enum Design {
    // Colors
    static let bg        = Color.black
    static let surface   = Color(red: 0.08, green: 0.08, blue: 0.09)
    static let surfaceAlt = Color(red: 0.12, green: 0.12, blue: 0.13)
    static let text      = Color.white
    static let textDim   = Color.white.opacity(0.68)
    // Buttons use slightly darkened red for WCAG on small text
    static let accent    = Color(red: 234/255, green: 26/255, blue: 23/255) // #EA1A17
    static let brandRed  = Color(red: 237/255, green: 27/255, blue: 24/255) // #ED1B18
    static let border    = Color.white.opacity(0.12)
    static let good      = Color.green
    static let warn      = Color.orange

    // Metrics
    static let corner: CGFloat = 20
    static let pad: CGFloat = 16

    // Typography helpers
    static func title(_ text: String) -> some View { Text(text).font(.title2.bold()).foregroundColor(textColor) }
    static var textColor: Color { text }
    static var dimColor: Color { textDim }
}
