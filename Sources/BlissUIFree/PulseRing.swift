import SwiftUI

/// Ambient concentric breathing pulse ring for live metrics and cadence tracking.
public struct PulseRing<CenterContent: View>: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public var palette: GlowPalette
    public var isActive: Bool
    public var speed: Double
    public var size: CGFloat
    public var waveCount: Int
    private let centerContent: CenterContent

    public init(
        palette: GlowPalette = .ember,
        isActive: Bool = true,
        speed: Double = 1.0,
        size: CGFloat = 148,
        waveCount: Int = 3,
        @ViewBuilder centerContent: () -> CenterContent
    ) {
        self.palette = palette
        self.isActive = isActive
        self.speed = max(0.1, speed)
        self.size = size
        self.waveCount = max(2, min(5, waveCount))
        self.centerContent = centerContent()
    }

    public var body: some View {
        let paused = reduceMotion || !isActive || speed <= 0.01

        TimelineView(.animation(minimumInterval: 1.0 / 60.0, paused: paused)) { context in
            let elapsed = paused ? 0.0 : context.date.timeIntervalSinceReferenceDate * speed
            pulseStage(elapsed: elapsed)
        }
        .frame(width: size, height: size)
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private func pulseStage(elapsed: Double) -> some View {
        let coreDiameter = size * 0.56
        let breath = isActive ? (0.5 + 0.5 * sin(elapsed * 2.4)) : 0.0
        let coreScale = isActive ? (0.96 + 0.06 * breath) : 0.94

        ZStack {
            Circle()
                .fill(palette.primaryAccent.opacity(isActive ? (0.16 + 0.10 * breath) : 0.06))
                .frame(width: size * 0.78, height: size * 0.78)
                .blur(radius: size * 0.16)
                .blendMode(.plusLighter)

            ForEach(0..<waveCount, id: \.self) { index in
                let offset = Double(index) / Double(waveCount)
                let rawPhase = isActive
                    ? (elapsed * 0.42 + offset).truncatingRemainder(dividingBy: 1.0)
                    : offset * 0.65
                let phase = rawPhase < 0 ? rawPhase + 1.0 : rawPhase
                let waveScale = 0.56 + phase * 0.46
                let fade = isActive
                    ? pow(1.0 - phase, 1.65) * 0.68
                    : (1.0 - offset) * 0.22
                let waveColor = index.isMultiple(of: 2) ? palette.primaryAccent : palette.secondaryAccent

                ZStack {
                    Circle()
                        .fill(waveColor.opacity(fade * 0.28))
                        .blur(radius: 10)

                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    Color.clear,
                                    waveColor.opacity(fade * 0.55),
                                    Color.clear
                                ],
                                center: .center,
                                startRadius: size * 0.22,
                                endRadius: size * 0.50
                            )
                        )
                }
                .frame(width: size, height: size)
                .scaleEffect(waveScale)
                .blendMode(.plusLighter)
            }

            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                palette.primaryAccent.opacity(isActive ? 0.58 : 0.22),
                                palette.secondaryAccent.opacity(isActive ? 0.34 : 0.14),
                                Color.clear
                            ],
                            center: .center,
                            startRadius: 2,
                            endRadius: coreDiameter * 0.62
                        )
                    )
                    .blendMode(.plusLighter)

                Circle()
                    .fill(.ultraThinMaterial)
                    .shadow(color: .black.opacity(0.18), radius: 24, y: 10)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(white: 0.14).opacity(0.68),
                                Color(white: 0.08).opacity(0.84)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                palette.primaryAccent.opacity(isActive ? (0.28 + 0.14 * breath) : 0.08),
                                Color.clear
                            ],
                            center: .top,
                            startRadius: 2,
                            endRadius: coreDiameter * 0.6
                        )
                    )
                    .blendMode(.plusLighter)
            }
            .frame(width: coreDiameter, height: coreDiameter)
            .overlay(
                Circle().stroke(
                    LinearGradient(
                        colors: [Color.white.opacity(0.14), Color.clear],
                        startPoint: .top,
                        endPoint: .init(x: 0.5, y: 0.35)
                    ),
                    lineWidth: 1
                )
            )
            .scaleEffect(coreScale)

            centerContent
        }
    }
}

public extension PulseRing where CenterContent == PulseDefaultReadout {
    init(
        value: String,
        unit: String = "BPM",
        icon: String? = "heart.fill",
        palette: GlowPalette = .ember,
        isActive: Bool = true,
        speed: Double = 1.0,
        size: CGFloat = 148,
        waveCount: Int = 3
    ) {
        self.init(
            palette: palette,
            isActive: isActive,
            speed: speed,
            size: size,
            waveCount: waveCount
        ) {
            PulseDefaultReadout(
                value: value,
                unit: unit,
                icon: icon,
                palette: palette,
                isActive: isActive
            )
        }
    }
}

public struct PulseDefaultReadout: View {
    public let value: String
    public let unit: String
    public let icon: String?
    public let palette: GlowPalette
    public let isActive: Bool

    public init(
        value: String,
        unit: String,
        icon: String? = "heart.fill",
        palette: GlowPalette = .ember,
        isActive: Bool = true
    ) {
        self.value = value
        self.unit = unit
        self.icon = icon
        self.palette = palette
        self.isActive = isActive
    }

    public var body: some View {
        VStack(spacing: 2) {
            if let icon {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(isActive ? palette.primaryAccent : Color.white.opacity(0.54))
            }

            Text(value)
                .font(.system(size: 22, weight: .bold))
                .monospacedDigit()
                .foregroundStyle(Color.white)

            Text(unit)
                .font(.system(size: 10, weight: .semibold))
                .tracking(1.2)
                .foregroundStyle(Color.white.opacity(0.68))
        }
    }
}
