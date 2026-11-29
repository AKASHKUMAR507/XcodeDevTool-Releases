# XcodeDevTool (Releases & Binary SDK)

Official binary distribution repository for **XcodeDevTool** (macOS app + closed-source `XcodeDevToolSDK`).

## 1. Download Mac App

### One-Line `curl` Install
```bash
curl -fsSL https://raw.githubusercontent.com/AKASHKUMAR507/XcodeDevTool-Releases/main/install.sh | bash
```

Or download directly:
- **macOS DMG:** [XcodeDevTool.dmg](https://github.com/AKASHKUMAR507/XcodeDevTool-Releases/releases/latest/download/XcodeDevTool.dmg)
- **macOS ZIP:** [XcodeDevTool.zip](https://github.com/AKASHKUMAR507/XcodeDevTool-Releases/releases/latest/download/XcodeDevTool.zip)

## 2. Add `XcodeDevToolSDK` via Swift Package Manager

In Xcode: **File → Add Package Dependencies…** and paste:

```text
https://github.com/AKASHKUMAR507/XcodeDevTool-Releases
```

## 3. Quick Start

```swift
import SwiftUI
import XcodeDevToolSDK

#Preview {
    XcodeDevToolPreview("ProductDetailView") {
        ProductDetailView()
    }
}
```

For `Cmd + R` Simulator runs, call once in `App.init()` inside `#if DEBUG`:

```swift
#if DEBUG
XcodeDevTool.start(viewName: "MyApp", mode: .simulatorAndPreview)
#endif
```

## Contact
- **Akash Kumar** — [akashkumar32755@gmail.com](mailto:akashkumar32755@gmail.com)
