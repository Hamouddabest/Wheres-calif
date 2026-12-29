# Wheres calif — project status

Last updated: 2026-12-29

## Repository baseline

- Fork: Hamouddabest/Wheres-calif
- Upstream project: Dopamine
- Baseline branch: 3.x
- Development branch: wheres-calif/dev-foundation
- Existing top-level build entry point: Makefile
- The Makefile delegates to BaseBin, Packages, Application, and Standalone.

## First-pass findings

- The root README still contained Dopamine branding and upstream support claims; it has now been replaced on the development branch.
- The root Makefile still contains Dopamine-specific update commands and artifact naming.
- No root LICENSE, build.sh, or obvious .github/workflows/build.yml / .github/workflows/ci.yml was found at the checked paths. This is not a complete repository-wide inventory.
- iOS 27 support is not established.

## Work plan

1. Preserve the upstream baseline and work on the dedicated development branch.
2. Inventory project files, build scripts, dependencies, entitlements, and signing assumptions.
3. Identify branding and artifact-name references without changing security-sensitive behavior.
4. Add a read-only compatibility report.
5. Add build automation only after the actual toolchain and dependency requirements are known.
6. Record test devices, exact OS build numbers, logs, and known limitations.

## Guardrails

- Do not label a firmware supported based only on a version comparison.
- Do not ship or advertise an unverified jailbreak.
- Keep upstream attribution and licensing obligations intact.
- Prefer read-only diagnostics and reproducible research records.
