import SwiftUI

struct OnboardingView: View {
    var onComplete: () -> Void

    @State private var currentPage = 0
    @State private var logoVisible = false
    @State private var titleVisible = false
    @State private var subtitleVisible = false
    @State private var buttonVisible = false

    var body: some View {
        ZStack {
            // Dynamic background that changes per page
            Group {
                if currentPage == 0 {
                    OnboardingColors.onboardingBackground
                } else {
                    OnboardingColors.greenOnboardingBackground
                }
            }
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 0.45), value: currentPage)

            // Subtle radial highlight for visual depth
            RadialGradient(
                colors: [
                    Color.white.opacity(0.04),
                    Color.clear
                ],
                center: .top,
                startRadius: 80,
                endRadius: 500
            )
            .ignoresSafeArea()

            TabView(selection: $currentPage) {

                // MARK: - Screen 1: Health Introduction
                OnboardingPageView(
                    headline: "Health Recall",
                    subtext: "Recall your health experiences.\nLog body signals, sleep, energy, and patterns.",
                    buttonText: "Next",
                    showLogo: true,
                    useGreenTheme: false
                ) {
                    withAnimation(.easeInOut(duration: 0.45)) {
                        currentPage = 1
                    }
                }
                .tag(0)

                // MARK: - Screen 2: Privacy & Offline Assurance
                OnboardingPageView(
                    headline: "Offline & Secure",
                    subtext: "This app works entirely on your device.\nYour data stays private and is never shared.",
                    buttonText: "Get Started",
                    showLogo: false,
                    useGreenTheme: true
                ) {
                    onComplete()
                }
                .tag(1)

            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()

            // MARK: - Page Indicator
            VStack {
                Spacer()

                HStack(spacing: 8) {
                    ForEach(0..<2, id: \.self) { index in
                        Capsule()
                            .fill(Color.white.opacity(currentPage == index ? 0.9 : 0.25))
                            .frame(
                                width: currentPage == index ? 24 : 8,
                                height: 8
                            )
                            .animation(.easeInOut(duration: 0.3), value: currentPage)
                    }
                }

                Spacer()
                    .frame(height: 130)
            }
        }
    }
}

// MARK: - Individual Onboarding Page

private struct OnboardingPageView: View {
    let headline: String
    let subtext: String
    let buttonText: String
    let showLogo: Bool
    let useGreenTheme: Bool
    let action: () -> Void

    @State private var logoVisible = false
    @State private var titleVisible = false
    @State private var subtitleVisible = false
    @State private var buttonVisible = false

    private var activeAccentGlow: Color {
        useGreenTheme ? OnboardingColors.accentGreen : OnboardingColors.accentCyan
    }

    private var activeButtonGradient: LinearGradient {
        useGreenTheme ? OnboardingColors.greenButtonGradient : OnboardingColors.buttonGradient
    }

    private var activeButtonShadow: Color {
        useGreenTheme ? OnboardingColors.accentEmerald : OnboardingColors.accentTeal
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: 100)

            // MARK: - Icon Area
            if showLogo {
                HealthRecallLogoView(size: 200)
                    .scaleEffect(logoVisible ? 1.0 : 0.8)
                    .opacity(logoVisible ? 1.0 : 0.0)
            } else {
                // Privacy shield icon
                ZStack {
                    // Ambient glow
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    activeAccentGlow.opacity(0.12),
                                    Color.clear
                                ],
                                center: .center,
                                startRadius: 20,
                                endRadius: 100
                            )
                        )
                        .frame(width: 200, height: 200)

                    // Shield shape
                    Image(systemName: "lock.shield.fill")
                        .font(.system(size: 72, weight: .thin))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.9),
                                    Color.white.opacity(0.6)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                }
                .scaleEffect(logoVisible ? 1.0 : 0.8)
                .opacity(logoVisible ? 1.0 : 0.0)
            }

            Spacer()
                .frame(height: 56)

            // MARK: - Headline
            Text(headline)
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .tracking(0.5)
                .opacity(titleVisible ? 1.0 : 0.0)
                .offset(y: titleVisible ? 0 : 12)

            Spacer()
                .frame(height: 18)

            // MARK: - Supporting Text
            Text(subtext)
                .font(.system(size: 17, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.6))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 40)
                .opacity(subtitleVisible ? 1.0 : 0.0)
                .offset(y: subtitleVisible ? 0 : 10)

            Spacer()

            // MARK: - Primary Button
            Button {
                action()
            } label: {
                Text(buttonText)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(activeButtonGradient)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.15), lineWidth: 1)
                    )
                    .shadow(color: activeButtonShadow.opacity(0.45), radius: 16, y: 8)
            }
            .padding(.horizontal, 32)
            .opacity(buttonVisible ? 1.0 : 0.0)
            .offset(y: buttonVisible ? 0 : 16)

            Spacer()
                .frame(height: 50)
        }
        .onAppear {
            // Reset states for re-entry
            logoVisible = false
            titleVisible = false
            subtitleVisible = false
            buttonVisible = false

            withAnimation(.easeOut(duration: 0.7).delay(0.15)) {
                logoVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.45)) {
                titleVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.65)) {
                subtitleVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.85)) {
                buttonVisible = true
            }
        }
    }
}
