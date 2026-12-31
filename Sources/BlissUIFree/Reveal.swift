import SwiftUI

/// Staggered cascade entrance modifier.
public struct RevealModifier: ViewModifier {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    static let spring: Animation = .spring(response: 0.30, dampingFraction: 0.90)

    public let index: Int
    @State private var appeared = false

    public init(index: Int) {
        self.index = index
    }

    public func body(content: Content) -> some View {
        content
            .opacity(appeared ? 1.0 : 0.0)
            .offset(y: appeared || reduceMotion ? 0.0 : 12.0)
            .onAppear {
                if reduceMotion {
                    appeared = true
                } else {
                    withAnimation(Self.spring.delay(Double(index) * 0.025)) {
                        appeared = true
                    }
                }
            }
            .task {
                if !appeared {
                    try? await Task.sleep(for: .milliseconds(40 + index * 15))
                    if !appeared {
                        withAnimation(Self.spring) {
                            appeared = true
                        }
                    }
                }
            }
    }
}

public extension View {
    func reveal(_ index: Int) -> some View {
        modifier(RevealModifier(index: index))
    }
}
