# Launch compatibility check

The main screen now presents a read-only device check once per app launch.

It displays:
- iOS version
- Hardware identifier (when readable)
- Kernel release (when readable)
- OS build (when readable)
- Whether the existing environment manager detects a jailbreak

The result is deliberately reported as **UNVERIFIED**. Reading device metadata is not an exploit test and does not establish jailbreak compatibility. No kernel exploit is invoked by this check.

The follow-up action is state-aware:
- If no jailbreak is detected, the UI displays **Jailbreak (Unavailable)**.
- If a jailbreak is detected, the UI displays **Unjailbreak (Unavailable)**.

These actions only explain that the operation is not implemented; they do not change the device. The inherited jailbreak execution button on the main screen is disabled until a verified compatibility profile and safe implementation exist.

No iOS 27.0–27.3.1 compatibility is claimed. The project still requires a real device/build test before this launch flow can be considered validated.
