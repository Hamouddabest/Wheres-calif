import SwiftUI

// Built with the native macOS Xcode runner in GitHub Actions.
import Darwin
import UIKit

@main
struct WheresCalifApp: App {
    var body: some Scene { WindowGroup { CompatibilityView() } }
}

struct CompatibilityView: View {
    @State private var showUnavailable = false
    @State private var selectedAction = "Jailbreak"

    private var systemVersion: String { UIDevice.current.systemVersion }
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
            LinearGradient(colors: [Color(red: 0.055, green: 0.035, blue: 0.16),
                                    Color(red: 0.20, green: 0.055, blue: 0.38),
                                    Color(red: 0.035, green: 0.025, blue: 0.10)],
                           startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            ScrollView {
                VStack(spacing: 22) {
                    VStack(spacing: 10) {
                        Image(systemName: "shield.lefthalf.filled").font(.system(size: 54, weight: .semibold))
                        Text("Wheres calif").font(.system(size: 32, weight: .bold, design: .rounded))
                        Text("DEVICE COMPATIBILITY").font(.caption.weight(.bold)).tracking(2.5).foregroundStyle(.purple.opacity(0.9))
                    }.foregroundStyle(.white).padding(.top, 30)

                    VStack(alignment: .leading, spacing: 14) {
                        Label("Read-only kernel check", systemImage: "checkmark.shield").font(.headline)
                        infoRow("iOS version", systemVersion)
                        infoRow("Device identifier", hardware)
                        infoRow("OS build", build)
                        infoRow("Kernel release", kernel)
                        Divider().overlay(.white.opacity(0.2))
                        infoRow("Jailbreak indicators", jailbreakIndicators.isEmpty ? "Not detected (not proof)" : "Possible indicators found")
                        Text("Compatibility: UNVERIFIED").font(.headline).foregroundStyle(.orange)
                        Text("This app reads system information and checks common filesystem indicators only. It does not run an exploit. A negative result does not prove the device is not jailbroken.")
                            .font(.footnote).foregroundStyle(.white.opacity(0.72))
                    }.foregroundStyle(.white).padding(18)
                     .background(.white.opacity(0.09), in: RoundedRectangle(cornerRadius: 20))
                     .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.13)))

                    Button {
                        selectedAction = jailbreakIndicators.isEmpty ? "Jailbreak" : "Unjailbreak"
                        showUnavailable = true
                    } label: {
                        Label(jailbreakIndicators.isEmpty ? "Jailbreak (Unavailable)" : "Unjailbreak (Unavailable)",
                              systemImage: jailbreakIndicators.isEmpty ? "lock.open" : "lock")
                            .font(.headline).frame(maxWidth: .infinity).padding(.vertical, 16)
                            .background(.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))
                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.18)))
                    }.tint(.white)
                    Text("Actions are display-only in this diagnostic edition. No system changes are made.")
                        .font(.caption).multilineTextAlignment(.center).foregroundStyle(.white.opacity(0.58))
                    Text("Wheres calif • Diagnostic edition").font(.caption2).foregroundStyle(.white.opacity(0.4)).padding(.bottom, 28)
                }.padding(.horizontal, 20)
            }
        }.preferredColorScheme(.dark)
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
            Text(value).foregroundStyle(.white).multilineTextAlignment(.trailing).textSelection(.enabled)
        }.font(.subheadline)
    }

    private func sysctlString(_ name: String) -> String {
        var size = 0
        guard sysctlbyname(name, nil, &size, nil, 0) == 0, size > 0 else { return "Unavailable" }
        var bytes = [CChar](repeating: 0, count: size)
        guard sysctlbyname(name, &bytes, &size, nil, 0) == 0 else { return "Unavailable" }
        return String(cString: bytes)
    }
}
