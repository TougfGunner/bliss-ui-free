# Bliss UI Free

Small SwiftUI building blocks with soft light, real springs and haptics. No dependencies.

![Three colour sets](preview.png)

- **PulseRing**: a breathing ring for live numbers.
- **CapsuleControl**: a glass button that glows when it is on.
- **CapsuleSegmentedControl**: a sliding picker.
- **reveal(_:)**: items arrive one after another.
- **PressStyle**: a gentle press for any button.

They respect Reduce Motion. iOS 18 and macOS 15 or later.

```swift
import BlissUIFree

PulseRing(value: "72", palette: .ember)

CapsuleControl("Start", icon: "play.fill", isActive: isOn) { isOn.toggle() }

ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
    RowView(row).reveal(index)
}
```

Make your own colours with `GlowPalette(baseColor:primaryAccent:secondaryAccent:)`.

## Help

Open an issue for a bug or an idea. Pull requests are welcome: keep each one to a single change and run `swift test` first.

## Licence

MIT. Full screens are sold separately at [blissui.dev](https://blissui.dev).
