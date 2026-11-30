# Radmin VPN Mac (macOS 12.6.8 Intel · English UI)

> **Pay attention!**  
> The app hasn't been verified to work properly yet. This macOS 12.6.8 Intel (`x86_64`) + English UI build is still awaiting live connection testing with Windows peers—please keep this in mind before using it.

A native macOS client for Radmin VPN networks, forked from [islamyus/radmin-vpn-mac](https://github.com) and adapted for macOS 12.6.8 (Monterey) Intel (`x86_64`) with an English interface.

## Key Changes & Features

- **Intel & macOS 12 Support:** Adapted SwiftUI/Swift APIs and build scripts for Intel (`x86_64`) architecture on macOS 12.0+.
- **English UI:** Translated all application menus, dialogs, and setup prompts into English.
- **Native Networking:** Uses Rust/OpenRad and a macOS `utun` virtual adapter without requiring Wine or Rosetta.
- **Network Capabilities:** Join existing private Radmin VPN networks, view peer status, and communicate over assigned `26.x.x.x` IPv4 addresses.

## Quick Install & Build

1. Download a build from [Releases](../../releases) (once published), or build locally (requires Xcode Command Line Tools and Rust):
   ```zsh
   git clone https://github.com/keryxvoid/radmin-vpn-macOS-12.6.8.git
   cd radmin-vpn-macOS-12.6.8
   zsh scripts/build-engine.sh
   ```
2. Compile the SwiftUI app and `utun` bridge directly:
   ```zsh
   mkdir -p .build/direct
   SDK=\$(xcrun --show-sdk-path)
   clang -O2 -isysroot "\$SDK" -target x86_64-apple-macos12.0 -I Sources/CUtun/include -c Sources/CUtun/utun.c -o .build/direct/utun.o
   swiftc -O -whole-module-optimization -emit-module -emit-object -module-name RadminCore -sdk "\$SDK" -target x86_64-apple-macos12.0 Sources/RadminCore/*.swift -o .build/direct/RadminCore.o -emit-module-path .build/direct/RadminCore.swiftmodule
   swiftc -O -sdk "\$SDK" -target x86_64-apple-macos12.0 -I .build/direct -import-objc-header Sources/CUtun/include/CUtun.h Sources/RadminBridge/*.swift .build/direct/utun.o .build/direct/RadminCore.o -o .build/direct/radmin-bridge
   swiftc -O -sdk "\$SDK" -target x86_64-apple-macos12.0 -I .build/direct Sources/RadminMac/*.swift .build/direct/RadminCore.o -o .build/direct/RadminVPN
   ```
3. Open `Radmin VPN.app`, approve the one-time adapter service setup, and select **Network → Join Network…** (`⌘J`) to connect.

## Credits & License

- Original macOS client by [islamyus/radmin-vpn-mac](https://github.com) (**GPL-3.0-only**).
- OpenRad protocol engine by [gringoestrangeiro/openrad](https://github.com) (**MIT**).
