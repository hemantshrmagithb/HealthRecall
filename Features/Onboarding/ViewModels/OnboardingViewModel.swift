import SwiftUI

@Observable
final class OnboardingViewModel: @unchecked Sendable {
    var currentSlide: Int = 0

    let slides: [OnboardingSlide] = [
        OnboardingSlide(
            id: 0,
            title: "Track Your Health",
            subtitle: "Log daily health memories, moods, and wellness moments to build a meaningful picture of your well-being.",
            icon: "heart.text.square.fill",
            accentColor: OnboardingColors.slideColors[0]
        ),
        OnboardingSlide(
            id: 1,
            title: "Reflect & Grow",
            subtitle: "Look back on your health journey, discover patterns, and celebrate your progress over time.",
            icon: "brain.head.profile",
            accentColor: OnboardingColors.slideColors[1]
        ),
        OnboardingSlide(
            id: 2,
            title: "Stay Motivated",
            subtitle: "Earn XP, unlock achievements, and build streaks to stay on top of your wellness goals.",
            icon: "flame.fill",
            accentColor: OnboardingColors.slideColors[2]
        ),
        OnboardingSlide(
            id: 3,
            title: "Private & Secure",
            subtitle: "Your health memories stay on your device. No accounts, no cloud — just you and your journal.",
            icon: "lock.shield.fill",
            accentColor: OnboardingColors.slideColors[3]
        )
    ]

    var isLastSlide: Bool {
        currentSlide == slides.count - 1
    }

    var currentAccentColor: Color {
        slides[currentSlide].accentColor
    }

    func next() {
        if currentSlide < slides.count - 1 {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                currentSlide += 1
            }
        }
    }

    func goTo(_ index: Int) {
        guard index >= 0, index < slides.count else { return }
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            currentSlide = index
        }
    }
}
