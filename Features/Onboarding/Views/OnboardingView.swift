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
                    title: "HealthRecall",
                    headline: "Take Control of Your Health",
                    subtext: "Recall your health experiences.Log body signals, sleep, energy, and patterns.",
                    buttonText: "Next",
                    showPulseIcon: true,
                    useGreenTheme: false
                ) {
                    withAnimation(.easeInOut(duration: 0.45)) {
                        currentPage = 1
                    }
                }
                .tag(0)

                // MARK: - Screen 2: Privacy & Security Assurance
                OnboardingPageView(
                    title: "HealthRecall",
                    headline: "Privacy & Security First",
                    subtext: "This app works entirely on your device.Your data stays private and is never shared.",
                    buttonText: "Get Started",
                    showPulseIcon: false,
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
                        let isActive = (currentPage == index)
                        Capsule()
                            .fill(Color.white.opacity(isActive ? 0.9 : 0.25))
                            .frame(
                                width: isActive ? 24 : 8,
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

// MARK: - Shield Logo Component

private struct ShieldLogoView: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            // Ambient glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(red: 0.4, green: 0.0, blue: 0.4).opacity(0.15),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: size * 0.1,
                        endRadius: size * 0.6
                    )
                )
                .frame(width: size * 1.5, height: size * 1.5)

            // Outer Shield (White)
            ShieldShape()
                .fill(Color.white)
                .frame(width: size, height: size * 1.15)

            // Inner Shield (Purple)
            ShieldShape()
                .fill(Color(red: 0.4, green: 0.04, blue: 0.25)) // Reference purple
                .frame(width: size * 0.82, height: size * 0.95)

            // Keyhole
            VStack(spacing: -size * 0.02) {
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.22, height: size * 0.22)

                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.white)
                    .frame(width: size * 0.12, height: size * 0.24)
            }
            .offset(y: -size * 0.02)
        }
    }
}

// MARK: - Medical Pulse Icon Component (Screen 1)

private struct MedicalPulseIconView: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            // Ambient soft glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            OnboardingColors.accentRed.opacity(0.12),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: size * 0.1,
                        endRadius: size * 0.7
                    )
                )
                .frame(width: size * 1.8, height: size * 1.8)

            // 1) Journal Background (Minimalist)
            RoundedRectangle(cornerRadius: size * 0.15, style: .continuous)
                .fill(Color.white.opacity(0.08))
                .frame(width: size * 0.85, height: size * 1.1)
                .overlay(
                    RoundedRectangle(cornerRadius: size * 0.15, style: .continuous)
                        .stroke(Color.white.opacity(0.15), lineWidth: 1.5)
                )

            // 2) Page Lines (Journal detail)
            VStack(alignment: .leading, spacing: size * 0.12) {
                ForEach(0..<4) { i in
                    Capsule()
                        .fill(Color.white.opacity(i == 0 ? 0.25 : 0.15))
                        .frame(width: size * (i == 0 ? 0.35 : 0.45), height: 3)
                }
            }
            .offset(x: -size * 0.05, y: -size * 0.1)

            // 3) Heartbeat/Pulse path (Vibrant Red)
            PulseShape()
                .trim(from: 0, to: 1)
                .stroke(
                    LinearGradient(
                        colors: [OnboardingColors.accentRed, .white],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round)
                )
                .frame(width: size * 1.0, height: size * 0.5)
                .shadow(color: OnboardingColors.accentRed.opacity(0.4), radius: 10)
                .offset(y: size * 0.15)
        }
    }
}

private struct PulseShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        let centerY = h / 2

        // Start horizontal
        path.move(to: CGPoint(x: 0, y: centerY))
        path.addLine(to: CGPoint(x: w * 0.2, y: centerY))
        
        // Minor dip
        path.addLine(to: CGPoint(x: w * 0.25, y: centerY + h * 0.1))
        
        // Large spike (QRS complex style)
        path.addLine(to: CGPoint(x: w * 0.35, y: centerY - h * 0.4))
        path.addLine(to: CGPoint(x: w * 0.45, y: centerY + h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.5, y: centerY))
        
        // Minor recovery
        path.addLine(to: CGPoint(x: w * 0.6, y: centerY - h * 0.15))
        path.addLine(to: CGPoint(x: w * 0.7, y: centerY))
        
        // End horizontal
        path.addLine(to: CGPoint(x: w * 1.0, y: centerY))
        
        return path
    }
}

// MARK: - Privacy & Security Icon Component (Screen 2)

private struct PrivacyShieldIconView: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            // Ambient soft glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            OnboardingColors.accentGreen.opacity(0.12),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: size * 0.1,
                        endRadius: size * 0.8
                    )
                )
                .frame(width: size * 2.0, height: size * 2.0)

            // 1) Outer Shield Stroke (Robust & Secure)
            ShieldShape()
                .stroke(
                    LinearGradient(
                        colors: [.white.opacity(0.4), OnboardingColors.accentGreen.opacity(0.2)],
                        startPoint: .top,
                        endPoint: .bottom
                    ),
                    lineWidth: 3
                )
                .frame(width: size * 1.15, height: size * 1.3)

            // 2) Inner Glassmorphic Shield Core
            ShieldShape()
                .fill(Color.white.opacity(0.06))
                .frame(width: size * 0.95, height: size * 1.08)
                .overlay(
                    ShieldShape()
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )

            // 3) Safe Lock Center
            VStack(spacing: 0) {
                // Shackle (Rounded & Thick)
                RoundedRectangle(cornerRadius: size * 0.12)
                    .stroke(
                        LinearGradient(
                            colors: [.white.opacity(0.8), .white.opacity(0.4)],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 4
                    )
                    .frame(width: size * 0.35, height: size * 0.35)
                    .offset(y: size * 0.08)
                
                // Lock Body (Solid Shield/Rect)
                RoundedRectangle(cornerRadius: 6)
                    .fill(
                        LinearGradient(
                            colors: [.white.opacity(0.9), .white.opacity(0.7)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: size * 0.5, height: size * 0.45)
                    .overlay(
                        // Keyhole Detail
                        VStack(spacing: -1) {
                            Circle()
                                .fill(OnboardingColors.accentGreen.opacity(0.8))
                                .frame(width: size * 0.12, height: size * 0.12)
                            
                            Rectangle()
                                .fill(OnboardingColors.accentGreen.opacity(0.8))
                                .frame(width: size * 0.05, height: size * 0.12)
                        }
                        .offset(y: 2)
                    )
                    .shadow(color: OnboardingColors.accentGreen.opacity(0.4), radius: 10)
            }
            .offset(y: -size * 0.05)
        }
    }
}

private struct ShieldShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height

        path.move(to: CGPoint(x: width * 0.5, y: height * 0.05))
        path.addCurve(to: CGPoint(x: width * 0.95, y: height * 0.25),
                      control1: CGPoint(x: width * 0.75, y: -0.05),
                      control2: CGPoint(x: width * 0.95, y: height * 0.15))
        path.addLine(to: CGPoint(x: width * 0.95, y: height * 0.65))
        path.addCurve(to: CGPoint(x: width * 0.5, y: height),
                      control1: CGPoint(x: width * 0.95, y: height * 0.85),
                      control2: CGPoint(x: width * 0.75, y: height * 0.95))
        path.addCurve(to: CGPoint(x: width * 0.05, y: height * 0.65),
                      control1: CGPoint(x: width * 0.25, y: height * 0.95),
                      control2: CGPoint(x: width * 0.05, y: height * 0.85))
        path.addLine(to: CGPoint(x: width * 0.05, y: height * 0.25))
        path.addCurve(to: CGPoint(x: width * 0.5, y: height * 0.05),
                      control1: CGPoint(x: width * 0.05, y: height * 0.15),
                      control2: CGPoint(x: width * 0.25, y: -0.05))
        path.closeSubpath()

        return path
    }
}

// MARK: - Individual Onboarding Page

private struct OnboardingPageView: View {
    let title: String?
    let headline: String
    let subtext: String
    let buttonText: String
    let showPulseIcon: Bool // Changed from showLogo
    let useGreenTheme: Bool
    let action: () -> Void

    @State private var iconVisible = false // Renamed from logoVisible
    @State private var titleVisible = false
    @State private var headlineVisible = false // New state for headline animation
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
            if showPulseIcon {
                // Professional Medical Pulse Icon for Screen 1
                MedicalPulseIconView(size: 160)
                    .scaleEffect(iconVisible ? 1.0 : 0.8)
                    .opacity(iconVisible ? 1.0 : 0.0)
            } else if useGreenTheme {
                // Privacy & Security Icon for Screen 2
                PrivacyShieldIconView(size: 150)
                    .scaleEffect(iconVisible ? 1.0 : 0.8)
                    .opacity(iconVisible ? 1.0 : 0.0)
            } else {
                // Fallback (Rarely triggered based on showPulseIcon logic)
                ShieldLogoView(size: 150)
                    .scaleEffect(iconVisible ? 1.0 : 0.8)
                    .opacity(iconVisible ? 1.0 : 0.0)
            }

            Spacer()
                .frame(height: 72)

            // MARK: - Title (App Branding)
            if let title {
                Text(title)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.8))
                    .opacity(titleVisible ? 1.0 : 0.0)
                    .offset(y: titleVisible ? 0 : 8)
                    .padding(.bottom, 6)
            }

            // MARK: - Headline
            Text(headline)
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .tracking(0.5)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .opacity(headlineVisible ? 1.0 : 0.0)
                .offset(y: headlineVisible ? 0 : 12)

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
                HapticManager.shared.buttonTap()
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
            iconVisible = false
            titleVisible = false
            headlineVisible = false
            subtitleVisible = false
            buttonVisible = false

            withAnimation(.easeOut(duration: 0.7).delay(0.15)) {
                iconVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.45)) {
                titleVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.60)) {
                headlineVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.80)) {
                subtitleVisible = true
            }
            withAnimation(.easeOut(duration: 0.6).delay(1.0)) {
                buttonVisible = true
            }
        }
    }
}
