import SwiftUI
import UIKit

/// Centralized manager for handling haptic feedback across the app.
/// Respects the "isHapticEnabled" user preference.
struct HapticManager {
    static let shared = HapticManager()
    
    private init() {}
    
    private var isEnabled: Bool {
        UserDefaults.standard.bool(forKey: "isHapticEnabled")
    }
    
    /// Triggered for light interactions, like switching tabs.
    func tabSelection() {
        guard isEnabled else { return }
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.prepare()
        generator.impactOccurred()
    }
    
    /// Triggered for primary actions, like tapping "Next" or "Save".
    func buttonTap() {
        guard isEnabled else { return }
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()
    }
    
    /// Triggered when a value or selection changes (e.g., pill selection).
    func selectionChanged() {
        guard isEnabled else { return }
        let generator = UISelectionFeedbackGenerator()
        generator.prepare()
        generator.selectionChanged()
    }
    
    /// Triggered for notifications like success or error.
    func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        guard isEnabled else { return }
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(type)
    }
}
