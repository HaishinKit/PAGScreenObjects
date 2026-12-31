# 🎞️ PAGHaishinKit

[![Platform](https://img.shields.io/badge/platform-iOS%2016%2B%20%7C%20macOS%2013%2B-blue)](Sources/PAGHaishinKit.docc/PAGHaishinKit.md)
[![License](https://img.shields.io/badge/License-BSD--3--Clause-blue)](LICENSE.md)

Optional `.pag` animation layers for [HaishinKit.swift](https://github.com/HaishinKit/HaishinKit.swift), backed by [libpag-xcframework](https://github.com/HaishinKit/libpag-xcframework).

## ✨ Features

- Silent, looping animations and transparent Core Image offscreen composition.
- Asynchronous first-frame loading, explicit pause and decoder release.
- Bounded CPU decoding on iOS and macOS.

## 📦 Installation

Use the development branch until a version is released. Add the package with SwiftPM and select the `PAGHaishinKit` product.

```swift
.package(url: "https://github.com/HaishinKit/PAGHaishinKit.git", branch: "main")
```

Requires HaishinKit 2.3.3 or later, iOS 16+ or macOS 13+, and arm64. iOS application extensions are unsupported.

## 📖 Documentation

- [API usage and lifecycle](Sources/PAGHaishinKit.docc/PAGHaishinKit.md)
- [Build and validation](BUILDING.md)

## 🧪 Examples

The [HaishinKit.swift](https://github.com/HaishinKit/HaishinKit.swift) iOS and macOS examples support PAG through their opt-in project. Clone both repositories next to each other and, from the HaishinKit.swift checkout, run:

```sh
ruby Examples/scripts/prepare-pag-example.rb
open Examples/Examples-PAG.xcworkspace
```

Set `PAG_HAISHINKIT_PACKAGE_DIR` if the PAGHaishinKit checkout is elsewhere.

Choose PAG from the publishing preview's object controls. The sample supports replacement, movement, resizing and deletion.

## 📜 License

BSD-3-Clause. See the [distribution notices](Sources/PAGHaishinKit.docc/PAGHaishinKit.md#distribution-notices) for binary dependency requirements.
