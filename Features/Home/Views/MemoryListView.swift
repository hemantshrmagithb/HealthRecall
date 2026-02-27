import SwiftUI

// MARK: - Health Card Row (Home List Cell)

struct HealthCardRow: View {
    let memory: Memory
    var isSelected: Bool = false
    var isSelectionMode: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            if isSelectionMode {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 22))
                    .foregroundStyle(isSelected ? AppColors.primary : Color(.tertiaryLabel))
                    .transition(.move(edge: .leading).combined(with: .opacity))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(memory.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color(.label))
                    .lineLimit(1)

                Text(memory.summary)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(Color(.secondaryLabel))
                    .lineLimit(1)

                Text(memory.relativeDate)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(Color(.tertiaryLabel))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: isSelectionMode)
    }
}
