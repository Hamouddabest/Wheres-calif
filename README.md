# Wheres calif

**Wheres calif** is an independent research project based on the Dopamine codebase.

> **Status: experimental / not a jailbreak release.** This repository does not currently provide an iOS 27 jailbreak. No iOS 27 exploit, kernel implementation, or device compatibility has been verified.

## Project goals

- Maintain a clearly documented research fork.
- Audit the inherited build system and supported-platform assumptions.
- Add transparent device and firmware reporting before attempting any install or modification.
- Investigate platform changes through responsible, non-destructive research.
- Keep upstream attribution and distinguish inherited code from original project work.

## Compatibility

The upstream README currently describes Dopamine's existing supported firmware/device combinations. Those claims do **not** establish support for iOS 27.0–27.3.1.

Wheres calif must not report a firmware as supported merely because a version string passes a check. A compatibility result must be backed by verified device-family, architecture, kernel, and implementation evidence. Until then, iOS 27 targets are **unverified / unsupported**.

See [iOS 27 compatibility status](docs/IOS27_COMPATIBILITY.md).

## Build

This is an Xcode/Apple-platform project with multiple native components. The repository's top-level Makefile delegates builds to BaseBin, Packages, Application, and Standalone. A successful build requires the appropriate Apple toolchain and dependencies; a GitHub Actions workflow alone cannot supply missing platform SDKs or signing credentials.

Build instructions will be documented after the existing scripts and dependencies have been audited.

## Upstream

This project is derived from [Dopamine](https://github.com/opa334/Dopamine). Please consult the upstream repository for its original history, authorship, and licensing information. Wheres calif is not an official Dopamine release and is not affiliated with its maintainers.

## Safety

Do not install experimental builds on a primary device or use them to bypass protections on devices you do not own or administer. No release or installation instructions are provided until the target platform and build are independently verified.
