import SwiftUI
import Darwin
import UIKit

@main
struct WheresCalifApp: App {
    var body: some Scene {
        WindowGroup { CompatibilityView() }
    }
}

struct CompatibilityView: View {
    @State private var showUnavailable = false
    @State private var selectedAction = "Diagnostic action"

    // Read the version directly from two independent system APIs.
    // Neither value is inferred from the kernel release or project settings.
    private var deviceVersion: String {
        UIDevice.current.systemVersion
    }

    private var processVersion: String {
        let version = ProcessInfo.processInfo.operatingSystemVersion
        return "\(version.majorVersion).\(version.minorVersion).\(version.patchVersion)"
    }

    private var versionReadout: String {
        deviceVersion == processVersion
            ? deviceVersion
            : "Mismatch — UIKit: \(deviceVersion), ProcessInfo: \(processVersion)"
    }

    private var hardware: String { sysctlString("hw.machine") }
    private var build: String { sysctlString("kern.osversion") }

    private var kernel: String {
        var info = utsname()
        guard uname(&info) == 0 else { return "Unavailable" }
        let release = info.release
        return withUnsafePointer(to: release) {
            $0.withMemoryRebound(to: CChar.self, capacity: MemoryLayout.size(ofValue: release)) {
                String(cString: $0)
            }
        }
    }

    private var jailbreakIndicators: [String] {
        ["/Applications/Cydia.app", "/Library/MobileSubstrate/MobileSubstrate.dylib", "/var/jb", "/usr/bin/ssh"]
            .filter { FileManager.default.fileExists(atPath: $0) }
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.055, green: 0.035, blue: 0.16),
                         Color(red: 0.20, green: 0.055, blue: 0.38),
                         Color(red: 0.035, green: 0.025, blue: 0.10)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 22) {
                    VStack(spacing: 10) {
                        Image(systemName: "shield.lefthalf.filled")
                            .font(.system(size: 54, weight: .semibold))
                        Text("Wheres calif")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                        Text("DEVICE DIAGNOSTICS")
                            .font(.caption.weight(.bold))
                            .tracking(2.5)
                            .foregroundStyle(.purple.opacity(0.9))
                    }
                    .foregroundStyle(.white)
                    .padding(.top, 30)

                    VStack(alignment: .leading, spacing: 14) {
                        Label("Read-only device information", systemImage: "checkmark.shield")
                            .font(.headline)

                        infoRow("Detected iOS version", versionReadout)
                        infoRow("UIKit version", deviceVersion)
                        infoRow("ProcessInfo version", processVersion)
                        infoRow("Device identifier", hardware)
                        infoRow("OS build", build)
                        infoRow("Kernel release", kernel)

                        Divider().overlay(.white.opacity(0.2))

                        infoRow(
                            "Jailbreak indicators",
                            jailbreakIndicators.isEmpty
                                ? "Not detected (not proof)"
                                : "Possible indicators found"
                        )

                        Text("Compatibility: UNKNOWN")
                            .font(.headline)
                            .foregroundStyle(.orange)

                        Text("No Wheres calif device-and-firmware combination has been verified. A matching iOS version alone does not establish jailbreak compatibility.")
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.72))

                        Text("If the two version APIs disagree, treat the detected version as unresolved. This app does not substitute a project target version for the device's actual version.")
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.72))
                    }
                    .foregroundStyle(.white)
                    .padding(18)
                    .background(.white.opacity(0.09), in: RoundedRectangle(cornerRadius: 20))
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.13)))

                    Button {
                        selectedAction = "Diagnostic action"
                        showUnavailable = true
                    } label: {
                        Label("Jailbreak actions unavailable", systemImage: "lock")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))
                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.18)))
                    }
                    .tint(.white)

                    Text("Diagnostic edition only. No exploit, jailbreak, unjailbreak, or system modification is performed.")
                        .font(.caption)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.58))

                    Text("Wheres calif • Diagnostic edition")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.4))
                        .padding(.bottom, 28)
                }
                .padding(.horizontal, 20)
            }
        }
        .preferredColorScheme(.dark)
        .alert("\(selectedAction) unavailable", isPresented: $showUnavailable) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("This diagnostic build does not contain jailbreak or jailbreak-removal functionality. No changes were made.")
        }
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack(alignment: .top) {
            Text(title).foregroundStyle(.white.opacity(0.62))
            Spacer(minLength: 12)
            Text(value)
                .foregroundStyle(.white)
                .multilineTextAlignment(.trailing)
                .textSelection(.enabled)
        }
        .font(.subheadline)
    }

    private func sysctlString(_ name: String) -> String {
        var size = 0
        guard sysctlbyname(name, nil, &size, nil, 0) == 0, size > 0 else {
            return "Unavailable"
        }
        var bytes = [CChar](repeating: 0, count: size)
        guard sysctlbyname(name, &bytes, &size, nil, 0) == 0 else {
            return "Unavailable"
        }
        return String(cString: bytes)
    }
}
