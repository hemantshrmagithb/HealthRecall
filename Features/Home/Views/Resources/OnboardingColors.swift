import SwiftUI

enum OnboardingColors {
    // MARK: - Deep Red Premium Palette (Screen 1)

    /// Rich deep crimson — primary brand anchor
    static let deepTeal = Color(red: 0.55, green: 0.08, blue: 0.10)

    /// Near-black maroon for gradient depth
    static let darkForest = Color(red: 0.22, green: 0.03, blue: 0.05)

    /// Warm mid-red accent for button highlights
    static let accentCyan = Color(red: 0.78, green: 0.16, blue: 0.18)

    /// Deeper crimson for button gradient end-stop
    static let accentTeal = Color(red: 0.55, green: 0.08, blue: 0.10)

    /// Near-black with red tint for the deepest gradient stop
    static let richBlack = Color(red: 0.08, green: 0.02, blue: 0.03)

    // MARK: - Deep Green Premium Palette (Screen 2)

    /// Rich deep emerald — primary green anchor
    static let deepGreen = Color(red: 0.08, green: 0.42, blue: 0.22)

    /// Near-black forest for green gradient depth
    static let darkGreenForest = Color(red: 0.03, green: 0.16, blue: 0.08)

    /// Vibrant mid-green accent for button highlights
    static let accentGreen = Color(red: 0.16, green: 0.65, blue: 0.35)

    /// Deeper emerald for button gradient end-stop
    static let accentEmerald = Color(red: 0.08, green: 0.42, blue: 0.22)

    /// Near-black with green tint for the deepest gradient stop
    static let richGreenBlack = Color(red: 0.02, green: 0.06, blue: 0.03)

    // MARK: - Red Onboarding Background Gradient (Screen 1)

    /// Premium cinematic gradient — dark maroon flowing into near-black
    static let onboardingBackground = LinearGradient(
        colors: [
            darkForest,
            deepTeal,
            deepTeal.opacity(0.9),
            richBlack
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    // MARK: - Green Onboarding Background Gradient (Screen 2)

    /// Premium cinematic gradient — dark emerald flowing into near-black
    static let greenOnboardingBackground = LinearGradient(
        colors: [
            darkGreenForest,
            deepGreen,
            deepGreen.opacity(0.9),
            richGreenBlack
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    // MARK: - Red Button Gradient (Screen 1)

    /// Rich red gradient for the primary CTA
    static let buttonGradient = LinearGradient(
        colors: [
            accentCyan,
            accentTeal
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: - Green Button Gradient (Screen 2)

    /// Rich green gradient for the primary CTA
    static let greenButtonGradient = LinearGradient(
        colors: [
            accentGreen,
            accentEmerald
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
