import SwiftUI

struct OnboardingView: View {
    @State private var viewModel = OnboardingViewModel()
    var onComplete: () -> Void

    var body: some View {
        ZStack {
            // Animated background
            backgroundGradient
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.5), value: viewModel.currentSlide)

            VStack(spacing: 0) {
                // Slide content
                TabView(selection: $viewModel.currentSlide) {
                    ForEach(viewModel.slides) { slide in
                        OnboardingSlideView(slide: slide)
                            .tag(slide.id)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                // Bottom controls
                VStack(spacing: AppSpacing.lg) {
                    OnboardingProgressView(
                        totalSlides: viewModel.slides.count,
                        currentSlide: viewModel.currentSlide,
                        accentColor: viewModel.currentAccentColor
                    )

                    // Action button
                    Button {
                        if viewModel.isLastSlide {
                            onComplete()
                        } else {
                            viewModel.next()
                        }
                    } label: {
                        HStack(spacing: AppSpacing.sm) {
                            Text(viewModel.isLastSlide ? "Get Started" : "Next")
                                .font(AppTypography.headline)

                            Image(systemName: viewModel.isLastSlide ? "arrow.right.circle.fill" : "arrow.right")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(viewModel.currentAccentColor)
                        )
                        .shadow(color: viewModel.currentAccentColor.opacity(0.3), radius: 8, y: 4)
                    }
                    .padding(.horizontal, AppSpacing.xl)
                    .animation(.spring(response: 0.3), value: viewModel.isLastSlide)

                    // Skip button (not on last slide)
                    if !viewModel.isLastSlide {
                        Button("Skip") {
                            onComplete()
                        }
                        .font(AppTypography.subheadline)
                        .foregroundStyle(AppColors.textTertiary)
                    }
                }
                .padding(.bottom, AppSpacing.xl)
            }
        }
    }

    private var backgroundGradient: some View {
        OnboardingColors.background(for: viewModel.currentSlide)
    }
}
