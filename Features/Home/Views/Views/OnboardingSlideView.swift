import SwiftUI

struct OnboardingSlideView: View {
    let slide: OnboardingSlide

    var body: some View {
        VStack(spacing: AppSpacing.xl) {
            Spacer()

            OnboardingIconView(
                icon: slide.icon,
                accentColor: slide.accentColor,
                size: 100
            )

            VStack(spacing: AppSpacing.md) {
                Text(slide.title)
                    .font(AppTypography.title)
                    .foregroundStyle(AppColors.textPrimary)
                    .multilineTextAlignment(.center)

                Text(slide.subtitle)
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, AppSpacing.xl)
            }

            Spacer()
            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }
}
