import SwiftUI

/// Tactile button press style that scales subtly upon press down with a gentle spring return.
public struct PressStyle: ButtonStyle {
    public var scale: CGFloat

    public init(scale: CGFloat = 0.96) {
        self.scale = scale
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1.0)
            .animation(.spring(response: 0.26, dampingFraction: 0.70), value: configuration.isPressed)
    }
}

public struct TactilePressStyle: ButtonStyle {
    public var scale: CGFloat

    public init(scale: CGFloat = 0.92) {
        self.scale = scale
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1.0)
            .animation(.spring(response: 0.24, dampingFraction: 0.75), value: configuration.isPressed)
    }
}

public extension View {
    func pressable(scale: CGFloat = 0.96) -> some View {
        buttonStyle(PressStyle(scale: scale))
    }
}
