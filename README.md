# Linux desktop runtime preview

HalWare Linux Preview 0.1.2 for CachyOS / Arch Linux x86-64.

No GitHub login, licence key, HWID binding, Discord RPC or automatic application updater is required or included. Windows licensing is unchanged. The source remains private; this repository contains compiled runtime packages and installer documentation.

## X11 support

0.1.2 adds native X11 display selection, overlay geometry, focus handling and global Home shortcuts. The native build passed 44 tests (one Wayland-only display test skipped), and a render-only smoke test passed 24 frames at 1280x720 as an unprivileged user in Xvfb. Real KDE desktop sessions, compositor transparency, mixed-DPI displays and Xwayland remain unverified. KDE Wayland global shortcuts are still unfinished.

## Install

Run the reviewed installer as your normal user. It asks for sudo only to install runtime libraries through pacman, verifies the pinned archive checksum, and installs the runtime per-user. Open HalWare Linux Preview from the application menu. Home is the default menu key. The installer does not launch it automatically.

## Status

This is a desktop development preview, not a verified ready-to-play release. The supplied game backend still requires a separately permitted compatible driver and exact client compatibility. No driver is bundled, compiled, loaded or installed by this installer. Live game support and Windows feature parity remain unverified.

Third-party notices are included in each runtime package. Never put source, credentials, signing keys or private tokens in this public repository.
