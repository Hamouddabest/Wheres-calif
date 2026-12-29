# iOS 27 compatibility status

**Current result: NOT VERIFIED — DO NOT TREAT AS SUPPORTED**

Target versions under investigation: iOS 27.0 through 27.3.1.

## What is known

- The inherited Dopamine README lists its own supported firmware/device combinations.
- Those upstream claims do not extend to iOS 27.
- Changing a minimum/maximum version constant or UI check is not evidence of exploit or kernel compatibility.
- No Wheres calif iOS 27 jailbreak implementation has been validated.

## Evidence required before changing this status

| Area | Required evidence | Current status |
|---|---|---|
| Device family | Exact model identifier and SoC family | Not verified |
| Architecture | Supported userspace and kernel architecture | Not verified |
| Firmware | Exact build number, not only marketing version | Not verified |
| Kernel | Required kernel interfaces and mitigations assessed | Not verified |
| Exploit | A lawful, reproducible research result for the exact target | Not verified |
| Bootstrap | Userspace/bootstrap compatibility demonstrated | Not verified |
| Stability | Repeated testing on dedicated test hardware | Not verified |
| Recovery | Tested recovery path and documented risks | Not verified |

## Compatibility checker rules

A checker must:
1. Read the device model identifier and OS version/build from the device.
2. Display detected facts separately from project support claims.
3. Return **UNVERIFIED** unless every required compatibility item has evidence.
4. Never attempt exploitation, installation, privilege escalation, or modification.
5. Explain that a version match alone does not mean a jailbreak is possible.

## Status vocabulary

- **Verified:** tested on the exact device and firmware with recorded evidence.
- **Partial:** some components are confirmed, but a required component remains untested.
- **Unverified:** insufficient evidence.
- **Unsupported:** known incompatibility or no implementation.

At present, all iOS 27.0–27.3.1 targets are **unverified** for Wheres calif.
