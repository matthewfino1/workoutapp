import SwiftUI

// Card
struct AvantiCard<Content: View>: View {
    @ViewBuilder var content: Content
    var padding: CGFloat = Design.pad
    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Design.surface)
            .overlay(RoundedRectangle(cornerRadius: Design.corner).stroke(Design.border))
            .cornerRadius(Design.corner)
            .shadow(color: .black.opacity(0.45), radius: 10, y: 6)
    }
}

// Buttons
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .padding(.horizontal, 16).padding(.vertical, 12)
            .frame(minWidth: 120)
            .background(Design.accent)
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .padding(.horizontal, 16).padding(.vertical, 12)
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Design.accent, lineWidth: 1))
            .foregroundColor(.white)
            .background(Design.surfaceAlt)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}
