// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI

struct RadminPreferences: View {
    @ObservedObject var model: RuntimeModel
    @AppStorage("appearance") private var appearance = RadminAppearance.dark.rawValue
    @State private var section = 0
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 4) {
                item("Theme", image: "paintpalette", index: 0)
                item("Connection", image: "server.rack", index: 1)
                item("About", image: "info.circle", index: 2)
                Spacer()
            }.padding(10).frame(width: 175).background(.quaternary.opacity(0.35))
            Divider()
            VStack(alignment: .leading, spacing: 18) {
                switch section {
                case 0:
                    Text("Choose color scheme").font(.headline)
                    Picker("Theme", selection: $appearance) {
                        ForEach(RadminAppearance.allCases, id: \.rawValue) { Text($0.title).tag($0.rawValue) }
                    }.pickerStyle(.radioGroup).labelsHidden()
                case 1:
                    Text("Connection Settings").font(.headline)
                    HStack {
                        Text("Device")
                        Spacer()
                        Text(model.deviceName).foregroundStyle(.secondary)
                    }
                    Toggle("Use relay only", isOn: $model.forceRelay).disabled(model.active)
                    Text(model.active ? "Disconnect VPN with the power button first to change connection mode." : "Relay routes traffic through a server when a direct peer connection is unavailable.")
                        .font(.system(size: 11)).foregroundStyle(.secondary)
                    Divider()
                    Text(model.bridgeServiceInstalled ? "Adapter service installed" : "Adapter without repeated admin passwords").font(.system(size: 12, weight: .medium))
                    Button(model.bridgeServiceInstalled ? "Update Adapter Service…" : "Install Service Once…") { model.installBridgeService() }
                        .disabled(model.active || model.bridgeInstallPending)
                    Text(model.bridgeInstallMessage.isEmpty ? "One admin approval during setup. Future reconnections use the system service." : model.bridgeInstallMessage)
                        .font(.system(size: 11)).foregroundStyle(.secondary).textSelection(.enabled)
                    Divider()
                    Group {
                        Text("Interface language: English").font(.system(size: 12))
                        Text("Proxy server and automatic updates are not supported in this version.")
                            .font(.system(size: 11)).foregroundStyle(.secondary)
                    }
                default:
                    Text("Radmin VPN for macOS").font(.headline)
                    Text("Version 0.3.3 · SwiftUI · OpenRad 2.0.1")
                    Text("Independent compatible client. Not affiliated with Famatech. Native connection without Wine or Windows components.")
                        .font(.system(size: 12)).foregroundStyle(.secondary)
                    Link("OpenRad Source Engine", destination: URL(string: "https://github.com/gringoestrangeiro/openrad")!)
                    Text("Licenses: GPL-3.0 and MIT. Full dependency notices are in Resources inside the app bundle.")
                        .font(.system(size: 11)).foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
            }.padding(24).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }.frame(width: 510, height: 420).navigationTitle("Settings")
            .preferredColorScheme(RadminAppearance(rawValue: appearance)?.scheme).tint(RadminColors.teal)
    }
    private func item(_ title: String, image: String, index: Int) -> some View {
        Button { section = index } label: {
            HStack(spacing: 8) {
                Image(systemName: image).font(.system(size: 15)).frame(width: 20).foregroundStyle(RadminColors.teal)
                Text(title).font(.system(size: 12)).lineLimit(1).fixedSize(horizontal: true, vertical: false)
                Spacer(minLength: 0)
            }.padding(.horizontal, 8).frame(height: 34).contentShape(Rectangle())
                .background(section == index ? Color.accentColor.opacity(0.2) : .clear, in: RoundedRectangle(cornerRadius: 6))
        }.buttonStyle(.plain)
    }
}
