import SwiftUI

enum OnboardingColors {
    // MARK: - Deep Blue/Cyan Premium Palette (Screen 1)

    /// Rich deep navy blue — primary brand anchor
    static let deepBlue = Color(red: 0.05, green: 0.15, blue: 0.25)

    /// Near-black navy for gradient depth
    static let darkNavyForest = Color(red: 0.02, green: 0.06, blue: 0.10)

    /// Vibrant cyan accent for button highlights
    static let accentCyan = Color(red: 0.16, green: 0.65, blue: 0.75)

    /// Deeper teal for button gradient end-stop
    static let accentTeal = Color(red: 0.08, green: 0.42, blue: 0.52)

    /// Pure black for gradient depth in dark mode
    static let richBlack = Color.black

    // MARK: - Deep Red Premium Palette (Screen 1)

    /// Rich deep medical red — primary brand anchor
    static let deepRed = Color(red: 0.45, green: 0.05, blue: 0.05)

    /// Near-black red for gradient depth
    static let darkRedForest = Color(red: 0.12, green: 0.02, blue: 0.02)

    /// Vibrant red for button highlights
    static let accentRed = Color(red: 0.85, green: 0.12, blue: 0.12)

    /// Deeper crimson for button gradient shadows
    static let accentMaroon = Color(red: 0.55, green: 0.08, blue: 0.08)

    // MARK: - Deep Green Premium Palette (Screen 2)

    /// Rich deep emerald — primary green anchor
    static let deepGreen = Color(red: 0.08, green: 0.42, blue: 0.22)

    /// Near-black forest for green gradient depth
    static let darkGreenForest = Color(red: 0.03, green: 0.16, blue: 0.08)

    /// Vibrant mid-green accent for button highlights
    static let accentGreen = Color(red: 0.16, green: 0.65, blue: 0.35)

    /// Deeper emerald for button gradient end-stop
    static let accentEmerald = Color(red: 0.08, green: 0.42, blue: 0.22)

    /// Pure black for gradient depth in dark mode
    static let richGreenBlack = Color.black

    // MARK: - Red Onboarding Background Gradient (Screen 1)

    /// Premium cinematic gradient — dark red flowing into pure black
    static let onboardingBackground = LinearGradient(
        colors: [
            darkRedForest,
            deepRed,
            deepRed.opacity(0.8),
            Color.black
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    // MARK: - Green Onboarding Background Gradient (Screen 2)

    /// Premium cinematic gradient — dark emerald flowing into pure black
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
            accentRed,
            accentMaroon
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
