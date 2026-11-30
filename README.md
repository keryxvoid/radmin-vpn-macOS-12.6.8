# Radmin VPN Mac (macOS 12.6.8 Intel · English UI)

A native macOS client for Radmin VPN networks, forked from [islamyus/radmin-vpn-mac](https://github.com) and ported to macOS 12.6.8 (Monterey) Intel (`x86_64`) with a full English interface.

## Key Changes & Features

- **Intel & macOS 12 Support:** Adapted SwiftUI/Swift APIs and build pipelines for Intel (`x86_64`) architecture on macOS 12.0+.
- **English UI:** Translated all application menus, dialogs, and setup prompts into English.
- **Native Networking:** Uses Rust/OpenRad and a macOS `utun` virtual adapter without requiring Wine or Rosetta.
- **Network Capabilities:** Join existing private Radmin VPN networks, view peer status, and communicate over assigned `26.x.x.x` IPv4 addresses.

## Quick Install & Build

1. Download the `.dmg` from [Releases](../../releases) or build locally:
   ```zsh
   git clone https://github.com
   cd radmin-vpn-macOS-12.6.8
   zsh scripts/build-engine.sh
   ```
2. Open `Radmin VPN.app`, bypass Gatekeeper if prompted, and authenticate the network adapter service.
3. Select **Network → Join Network…** (`⌘J`) to connect.

## Credits & License

- Original macOS client by [islamyus/radmin-vpn-mac](https://github.com) (**GPL-3.0-only**).
- OpenRad protocol engine by [gringoestrangeiro/openrad](https://github.com) (**MIT**).
