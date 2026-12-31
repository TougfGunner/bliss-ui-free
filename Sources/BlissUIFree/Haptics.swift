import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// Cross-platform tactile haptic feedback helper.
@MainActor
public enum Haptics {
    public static func rigidImpact(intensity: CGFloat = 0.82) {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.prepare()
        generator.impactOccurred(intensity: intensity)
        #endif
    }

    public static func softImpact(intensity: CGFloat = 0.55) {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: .soft)
        generator.prepare()
        generator.impactOccurred(intensity: intensity)
        #endif
    }

    public static func lightImpact(intensity: CGFloat = 0.65) {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.prepare()
        generator.impactOccurred(intensity: intensity)
        #endif
    }

    public static func mediumImpact(intensity: CGFloat = 0.78) {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred(intensity: intensity)
        #endif
    }

    public static func selectionTick() {
        #if os(iOS)
        let generator = UISelectionFeedbackGenerator()
        generator.prepare()
        generator.selectionChanged()
        #endif
    }
}
