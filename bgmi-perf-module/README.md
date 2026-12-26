# BGMI Performance - No FPS Drop (Magisk Module)

Root-only Magisk module to boost BGMI performance and reduce FPS drops.

## Features
- CPU governor set to performance
- GPU governor set to performance
- Thermal throttling disabled (best effort)
- I/O scheduler set to noop
- VM memory tweaks
- BGMI process priority boosted (renice -20) + OOM protection
- Touch boost enabled

## Install
1. Flash via Magisk Manager.
2. Reboot.
3. Launch BGMI.

## Notes
- Requires root + Magisk.
- Some thermal/GPU tweaks depend on device kernel support.
- Use at your own risk.
