import SwiftUI

// MARK: - Health Card Row (Home List Cell)

struct HealthCardRow: View {
    let memory: Memory

    var body: some View {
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
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }
}
