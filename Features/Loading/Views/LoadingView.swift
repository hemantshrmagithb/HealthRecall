import SwiftUI

struct LoadingView: View {
    var onFinished: () -> Void

    @State private var logoOpacity: Double = 0
    @State private var logoScale: CGFloat = 0.92

    var body: some View {
        ZStack {
            // Minimal system background
            Color(.systemBackground)
                .ignoresSafeArea()

            // Centered official heartbeat logo
            Image("official_loading_logo")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 140) // Modern, minimal size
                .opacity(logoOpacity)
                .scaleEffect(logoScale)
        }
        .onAppear {
            // Smooth 0.4s fade-in
            withAnimation(.easeOut(duration: 0.4)) {
                logoOpacity = 1.0
                logoScale = 1.0
            }

            // Automatic transition (shorter duration for a snappier feel)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                withAnimation(.easeInOut(duration: 0.4)) {
                    onFinished()
                }
            }
        }
    }
}

#Preview {
    LoadingView { }
}
