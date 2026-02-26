import SwiftUI

/// A premium SwiftUI-native logo for Health Recall.
/// Renders the intertwined stethoscope + medical cross motif
/// as a scalable vector composition.
struct HealthRecallLogoView: View {
    let size: CGFloat

    init(size: CGFloat = 200) {
        self.size = size
    }

    var body: some View {
        ZStack {
            // Soft ambient glow behind the logo
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.white.opacity(0.12),
                            Color.white.opacity(0.0)
                        ],
                        center: .center,
                        startRadius: size * 0.15,
                        endRadius: size * 0.55
                    )
                )
                .frame(width: size * 1.3, height: size * 1.3)

            // Main diamond container shape
            RoundedRectangle(cornerRadius: size * 0.18, style: .continuous)
                .fill(Color.white.opacity(0.12))
                .frame(width: size * 0.82, height: size * 0.82)
                .rotationEffect(.degrees(45))

            // Inner diamond accent
            RoundedRectangle(cornerRadius: size * 0.12, style: .continuous)
                .fill(Color.white.opacity(0.08))
                .frame(width: size * 0.58, height: size * 0.58)
                .rotationEffect(.degrees(45))

            // Central medical cross
            medicalCross
                .frame(width: size * 0.18, height: size * 0.18)
                .offset(y: -size * 0.12)

            // Stethoscope / intertwined paths
            stethoscopePaths
                .frame(width: size * 0.52, height: size * 0.52)
        }
        .frame(width: size, height: size)
    }

    // MARK: - Medical Cross

    private var medicalCross: some View {
        ZStack {
            // Horizontal bar
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(Color.white.opacity(0.9))
                .frame(width: 20, height: 7)

            // Vertical bar
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(Color.white.opacity(0.9))
                .frame(width: 7, height: 20)
        }
    }

    // MARK: - Stethoscope Paths

    private var stethoscopePaths: some View {
        Canvas { context, canvasSize in
            let w = canvasSize.width
            let h = canvasSize.height
            let strokeWidth: CGFloat = w * 0.075

            // Left flowing curve - represents one side of stethoscope tubing
            let leftPath = Path { p in
                p.move(to: CGPoint(x: w * 0.15, y: h * 0.25))
                p.addCurve(
                    to: CGPoint(x: w * 0.38, y: h * 0.72),
                    control1: CGPoint(x: w * 0.05, y: h * 0.50),
                    control2: CGPoint(x: w * 0.20, y: h * 0.68)
                )
                p.addCurve(
                    to: CGPoint(x: w * 0.62, y: h * 0.72),
                    control1: CGPoint(x: w * 0.48, y: h * 0.72),
                    control2: CGPoint(x: w * 0.55, y: h * 0.78)
                )
            }

            // Right flowing curve - other side of tubing
            let rightPath = Path { p in
                p.move(to: CGPoint(x: w * 0.85, y: h * 0.25))
                p.addCurve(
                    to: CGPoint(x: w * 0.62, y: h * 0.72),
                    control1: CGPoint(x: w * 0.95, y: h * 0.50),
                    control2: CGPoint(x: w * 0.80, y: h * 0.68)
                )
                p.addCurve(
                    to: CGPoint(x: w * 0.38, y: h * 0.72),
                    control1: CGPoint(x: w * 0.52, y: h * 0.72),
                    control2: CGPoint(x: w * 0.45, y: h * 0.78)
                )
            }

            // Central descending stem
            let stemPath = Path { p in
                p.move(to: CGPoint(x: w * 0.50, y: h * 0.45))
                p.addCurve(
                    to: CGPoint(x: w * 0.50, y: h * 0.88),
                    control1: CGPoint(x: w * 0.50, y: h * 0.60),
                    control2: CGPoint(x: w * 0.42, y: h * 0.80)
                )
            }

            // Draw with premium white strokes
            context.stroke(
                leftPath,
                with: .color(.white.opacity(0.85)),
                style: StrokeStyle(lineWidth: strokeWidth, lineCap: .round, lineJoin: .round)
            )
            context.stroke(
                rightPath,
                with: .color(.white.opacity(0.85)),
                style: StrokeStyle(lineWidth: strokeWidth, lineCap: .round, lineJoin: .round)
            )
            context.stroke(
                stemPath,
                with: .color(.white.opacity(0.7)),
                style: StrokeStyle(lineWidth: strokeWidth * 0.8, lineCap: .round, lineJoin: .round)
            )

            // Ear tips at top
            let earTipLeft = Path(ellipseIn: CGRect(
                x: w * 0.12, y: h * 0.20,
                width: strokeWidth * 1.2, height: strokeWidth * 1.2
            ))
            let earTipRight = Path(ellipseIn: CGRect(
                x: w * 0.82 - strokeWidth * 0.6, y: h * 0.20,
                width: strokeWidth * 1.2, height: strokeWidth * 1.2
            ))

            context.fill(earTipLeft, with: .color(.white.opacity(0.85)))
            context.fill(earTipRight, with: .color(.white.opacity(0.85)))

            // Chest piece circle at bottom
            let chestPiece = Path(ellipseIn: CGRect(
                x: w * 0.50 - strokeWidth * 0.9,
                y: h * 0.84,
                width: strokeWidth * 1.8,
                height: strokeWidth * 1.8
            ))
            context.fill(chestPiece, with: .color(.white.opacity(0.9)))
        }
    }
}
