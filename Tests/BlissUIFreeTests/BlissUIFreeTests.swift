import SwiftUI
import Testing
@testable import BlissUIFree

@MainActor
struct BlissUIFreeTests {
    @Test func waveCountStaysInRange() {
        #expect(PulseRing(waveCount: 0) { EmptyView() }.waveCount == 2)
        #expect(PulseRing(waveCount: 99) { EmptyView() }.waveCount == 5)
    }

    @Test func speedNeverReachesZero() {
        #expect(PulseRing(speed: -1) { EmptyView() }.speed == 0.1)
    }

    @Test func customPaletteIsKept() {
        let palette = GlowPalette(baseColor: .black, primaryAccent: .red, secondaryAccent: .blue)
        #expect(CapsuleControl("Play", palette: palette) {}.palette == palette)
    }

    @Test func pressScaleIsKept() {
        #expect(PressStyle(scale: 0.9).scale == 0.9)
    }
}
