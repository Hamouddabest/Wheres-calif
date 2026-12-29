# Initial build-system audit

## Confirmed build entry points

The root Makefile runs these sub-builds in order:

1. BaseBin
2. Packages
3. Application
4. Standalone

The Application Makefile builds the Xcode scheme named Dopamine and packages the resulting app as Dopamine.ipa and Dopamine.tipa. The Standalone Makefile creates Dopamine.tar. These names are part of the inherited build configuration; do not rename them until all project schemes, scripts, references, and release consumers have been mapped.

## Toolchain assumptions observed

- Xcode command-line build via xcodebuild.
- iOS SDK selected through the Apple toolchain.
- ldid is used for ad-hoc signing in the packaging recipe.
- Additional native subprojects are built through Makefiles.
- The repository includes generated/packaged base binaries and external dependency directories.

## Important limitations

- This was a targeted first-pass inspection, not a full source or dependency audit.
- No build was run; this environment does not provide the required Apple SDK/Xcode toolchain.
- No claim is made that the inherited project compiles or runs on iOS 27.
- Do not change bundle identifiers, entitlements, signing behavior, or exploit/kernel components as a branding-only task.

## Next audit steps

1. Inventory Xcode schemes, target build settings, Info.plist locations, and bundle identifiers.
2. Inventory external dependencies and how they are pinned or downloaded.
3. Inspect CI workflows and document which jobs can run on hosted macOS runners.
4. Separate harmless product branding from internal identifiers required by scripts or bootstrap components.
5. Add a read-only compatibility report only after confirming where the app obtains device metadata.


## Ubuntu diagnostic workflow

The diagnostic-app GitHub Actions workflow now runs on `ubuntu-24.04` and performs source/project-file validation only. It checks required files, parses the app's Info.plist and asset-catalog JSON, and verifies key Xcode project references.

It deliberately does **not** attempt to compile or package an iOS app. The diagnostic app uses UIKit/SwiftUI and requires Apple's iOS SDK and Xcode; those are not available on a standard Ubuntu runner. Consequently, this Ubuntu workflow does not produce an IPA artifact. A genuine iOS build must be performed by an Xcode-capable macOS build environment.
