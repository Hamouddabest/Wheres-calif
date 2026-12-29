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


## Diagnostic IPA workflow

The standalone diagnostic app workflow now targets `ubuntu-24.04` and uses the experimental Ubuntu iOS Toolchain project (Swift for Linux, `xtool`, and an iOS SDK imported from a user-supplied Xcode archive). It converts the diagnostic Xcode project, builds without code signing, packages the app into an unsigned IPA, and uploads the IPA as a 14-day Actions artifact.

**Required setup:** add a GitHub Actions repository secret named `XCODE_XIP_URL` containing a private direct-download URL for an Xcode `.xip` archive that the repository owner is entitled to use. Do not commit or publish the archive or SDK. The toolchain currently documents Ubuntu 24.04 x86_64 and Swift 6.3.3 / Xcode 26 as its tested configuration; this route is experimental and may need project-specific fixes. GitHub-hosted runner disk space and SDK extraction time are additional constraints.

The IPA is unsigned and must be signed with a valid installation method before it can be installed. This workflow builds only the separate read-only diagnostic app; it does not build or enable jailbreak functionality. A successful Actions run and uploaded artifact are required before claiming an IPA exists.
