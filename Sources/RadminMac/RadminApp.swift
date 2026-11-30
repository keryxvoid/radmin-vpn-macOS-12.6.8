// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI
import AppKit
import RadminCore

private let panel = Color(red: 0.085, green: 0.11, blue: 0.15)

@main
struct RadminApp: App {
    @StateObject private var model = RuntimeModel()
    var body: some Scene {
        WindowGroup {
            RadminWindow(model: model).frame(minWidth: 340, idealWidth: 360, minHeight: 420, idealHeight: 500)
        }
        Settings { RadminPreferences(model: model) }
        .commands {
            CommandGroup(replacing: .newItem) {}
            CommandMenu("System") {
                Button(model.active ? "Disconnect" : "Connect") { if model.active { model.disconnect() } else { model.connect() } }
                Divider()
                Button("Settings…") {
                    NSApp.sendAction(Selector(("showSettingsWindow:")), to: nil, from: nil)
                }
            }
            CommandMenu("Network") {
                Button("Create Network…") { model.showCreateNetwork = true }.keyboardShortcut("n").disabled(!model.serverConnected)
                Button("Join Network…") { model.showJoinNetwork = true }.keyboardShortcut("j").disabled(!model.serverConnected)
                Button("Retry Connections") { model.retryPeers() }.disabled(!model.serverConnected)
            }
        }
    }
}
