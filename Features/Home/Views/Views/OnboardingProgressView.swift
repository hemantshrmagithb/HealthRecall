import SwiftUI

struct OnboardingProgressView: View {
    let totalSlides: Int
    let currentSlide: Int
    let accentColor: Color

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            ForEach(0..<totalSlides, id: \.self) { index in
                Capsule()
                    .fill(index == currentSlide ? accentColor : accentColor.opacity(0.25))
                    .frame(
                        width: index == currentSlide ? 28 : 8,
                        height: 8
                    )
                    .animation(.spring(response: 0.35, dampingFraction: 0.7), value: currentSlide)
            }
        }
    }
}
