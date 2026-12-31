import SwiftUI

/// The three colours a glowing control needs. Use a preset or make your own.
public struct GlowPalette: Sendable, Hashable {
    public var baseColor: Color
    public var primaryAccent: Color
    public var secondaryAccent: Color

    public init(baseColor: Color, primaryAccent: Color, secondaryAccent: Color) {
        self.baseColor = baseColor
        self.primaryAccent = primaryAccent
        self.secondaryAccent = secondaryAccent
    }

    public static let ember = GlowPalette(
        baseColor: Color(red: 0.09, green: 0.07, blue: 0.06),
        primaryAccent: Color(red: 1.00, green: 0.45, blue: 0.24),
        secondaryAccent: Color(red: 1.00, green: 0.71, blue: 0.42)
    )

    public static let tide = GlowPalette(
        baseColor: Color(red: 0.05, green: 0.08, blue: 0.11),
        primaryAccent: Color(red: 0.36, green: 0.74, blue: 0.98),
        secondaryAccent: Color(red: 0.42, green: 0.90, blue: 0.84)
    )

    public static let moss = GlowPalette(
        baseColor: Color(red: 0.06, green: 0.08, blue: 0.06),
        primaryAccent: Color(red: 0.64, green: 0.86, blue: 0.40),
        secondaryAccent: Color(red: 0.90, green: 0.88, blue: 0.52)
    )
}
