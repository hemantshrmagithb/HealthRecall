import SwiftUI

struct OnboardingIconView: View {
    let icon: String
    let accentColor: Color
    let size: CGFloat

    init(icon: String, accentColor: Color, size: CGFloat = 80) {
        self.icon = icon
        self.accentColor = accentColor
        self.size = size
    }

    @State private var isAnimating = false

    var body: some View {
        ZStack {
            // Outer glow ring
            Circle()
                .fill(accentColor.opacity(0.1))
                .frame(width: size * 1.6, height: size * 1.6)
                .scaleEffect(isAnimating ? 1.05 : 0.95)

            // Inner gradient circle
            Circle()
                .fill(
                    LinearGradient(
                        colors: [accentColor.opacity(0.8), accentColor.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size, height: size)
                .shadow(color: accentColor.opacity(0.3), radius: 12, y: 4)

            // Icon
            Image(systemName: icon)
                .font(.system(size: size * 0.4, weight: .medium))
                .foregroundStyle(.white)
        }
        .onAppear {
            withAnimation(
                .easeInOut(duration: 2.0)
                .repeatForever(autoreverses: true)
            ) {
                isAnimating = true
            }
        }
    }
}
