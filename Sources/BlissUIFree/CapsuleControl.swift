import SwiftUI

/// Interactive frosted glass capsule button and toggle control.
public struct CapsuleControl: View {
    public var title: String
    public var icon: String?
    public var badge: String?
    public var palette: GlowPalette
    public var isActive: Bool
    public var isFullWidth: Bool
    public var action: () -> Void

    public init(
        _ title: String,
        icon: String? = nil,
        badge: String? = nil,
        palette: GlowPalette = .ember,
        isActive: Bool = false,
        isFullWidth: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.badge = badge
        self.palette = palette
        self.isActive = isActive
        self.isFullWidth = isFullWidth
        self.action = action
    }

    public var body: some View {
        Button {
            Haptics.rigidImpact()
            action()
        } label: {
            HStack(spacing: 10) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(isActive ? palette.primaryAccent : Color.white.opacity(0.92))
                        .symbolEffect(.bounce, value: isActive)
                }

                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(Color.white)
                    .lineLimit(1)

                if let badge {
                    Text(badge)
                        .font(.system(size: 12, weight: .bold))
                        .monospacedDigit()
                        .foregroundStyle(isActive ? palette.baseColor : Color.white.opacity(0.82))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(
                            Capsule()
                                .fill(isActive ? palette.primaryAccent : Color.white.opacity(0.12))
                        )
                }
            }
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .padding(.horizontal, 20)
            .frame(minHeight: 46)
            .contentShape(Capsule())
        }
        .buttonStyle(
            CapsuleButtonStyle(
                palette: palette,
                isActive: isActive
            )
        )
        .accessibilityAddTraits(isActive ? [.isButton, .isSelected] : [.isButton])
    }
}

public struct CapsuleButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public var palette: GlowPalette
    public var isActive: Bool

    public init(palette: GlowPalette = .ember, isActive: Bool = false) {
        self.palette = palette
        self.isActive = isActive
    }

    public func makeBody(configuration: Configuration) -> some View {
        let shape = Capsule()
        let isHighlighted = configuration.isPressed || isActive
        let haloOpacity: Double = configuration.isPressed ? 0.52 : (isActive ? 0.36 : 0.0)

        configuration.label
            .background {
                ZStack {
                    shape
                        .fill(
                            LinearGradient(
                                colors: [
                                    palette.primaryAccent.opacity(haloOpacity),
                                    palette.secondaryAccent.opacity(haloOpacity * 0.85)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .blur(radius: configuration.isPressed ? 18 : 14)

                    shape
                        .fill(.ultraThinMaterial)
                        .shadow(color: .black.opacity(0.18), radius: 24, y: 10)

                    shape
                        .fill(
                            LinearGradient(
                                colors: [
                                    isActive
                                        ? palette.primaryAccent.opacity(0.22)
                                        : Color(white: 0.14).opacity(0.66),
                                    isActive
                                        ? palette.secondaryAccent.opacity(0.16)
                                        : Color(white: 0.08).opacity(0.80)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                .compositingGroup()
            }
            .overlay(
                shape.stroke(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(isHighlighted ? 0.22 : 0.14),
                            Color.clear
                        ],
                        startPoint: .top,
                        endPoint: .init(x: 0.5, y: 0.35)
                    ),
                    lineWidth: 1
                )
            )
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.95 : 1.0)
            .animation(
                reduceMotion ? nil : .spring(response: 0.26, dampingFraction: 0.72),
                value: configuration.isPressed
            )
            .animation(
                reduceMotion ? nil : .spring(response: 0.38, dampingFraction: 0.80),
                value: isActive
            )
    }
}

public struct CapsuleSegmentItem<Value: Hashable & Sendable>: Identifiable, Sendable {
    public let id: Value
    public let title: String
    public let icon: String?

    public init(id: Value, title: String, icon: String? = nil) {
        self.id = id
        self.title = title
        self.icon = icon
    }
}

public struct CapsuleSegmentedControl<Value: Hashable & Sendable>: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var selectionNamespace

    public let items: [CapsuleSegmentItem<Value>]
    @Binding public var selection: Value
    public var palette: GlowPalette

    public init(
        items: [CapsuleSegmentItem<Value>],
        selection: Binding<Value>,
        palette: GlowPalette = .ember
    ) {
        self.items = items
        self._selection = selection
        self.palette = palette
    }

    public var body: some View {
        let trackShape = Capsule()

        HStack(spacing: 6) {
            ForEach(items) { item in
                let isSelected = item.id == selection

                Button {
                    guard selection != item.id else { return }
                    Haptics.rigidImpact(intensity: 0.85)
                    if reduceMotion {
                        selection = item.id
                    } else {
                        withAnimation(.spring(response: 0.36, dampingFraction: 0.78)) {
                            selection = item.id
                        }
                    }
                } label: {
                    HStack(spacing: 6) {
                        if let icon = item.icon {
                            Image(systemName: icon)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(isSelected ? palette.primaryAccent : Color.white.opacity(0.68))
                        }

                        Text(item.title)
                            .font(.system(size: 13, weight: .semibold))
                            .tracking(-0.1)
                            .foregroundStyle(isSelected ? Color.white : Color.white.opacity(0.68))
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 38)
                    .padding(.horizontal, 10)
                    .background {
                        if isSelected {
                            let pillShape = Capsule()
                            ZStack {
                                pillShape
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                palette.primaryAccent.opacity(0.26),
                                                palette.secondaryAccent.opacity(0.18)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                pillShape
                                    .fill(Color.white.opacity(0.08))
                            }
                            .overlay(
                                pillShape.stroke(
                                    LinearGradient(
                                        colors: [Color.white.opacity(0.14), Color.clear],
                                        startPoint: .top,
                                        endPoint: .init(x: 0.5, y: 0.35)
                                    ),
                                    lineWidth: 1
                                )
                            )
                            .matchedGeometryEffect(id: "segmentSelection", in: selectionNamespace)
                        }
                    }
                    .contentShape(Capsule())
                }
                .buttonStyle(PressStyle(scale: 0.96))
                .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : [.isButton])
            }
        }
        .padding(5)
        .background {
            ZStack {
                trackShape
                    .fill(.ultraThinMaterial)
                    .shadow(color: .black.opacity(0.18), radius: 24, y: 10)
                trackShape
                    .fill(Color(white: 0.08).opacity(0.76))
            }
            .compositingGroup()
        }
        .overlay(
            trackShape.stroke(
                LinearGradient(
                    colors: [Color.white.opacity(0.14), Color.clear],
                    startPoint: .top,
                    endPoint: .init(x: 0.5, y: 0.35)
                ),
                lineWidth: 1
            )
        )
    }
}
