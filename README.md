# HalWare Linux Preview 0.1.1

CachyOS / Arch Linux x86-64 development runtime by @5vu2 on Discord.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/DiyanDeveloper/desktop-runtime-downloads/main/install.sh | bash
```

No GitHub account, licence key or HWID binding is required by this Linux runtime. The installer uses your normal sudo/pacman approval for runtime dependencies, verifies the pinned archive SHA-256, and installs for the current user. It does not launch HalWare automatically.

Open **HalWare Linux Preview** from your application menu. Existing settings are preserved. Windows licensing is unchanged.

## Development status

KDE gameplay support is unfinished: game focus, global menu restoration, exact current Sober compatibility and Windows feature parity remain unverified. A compatible permitted driver is required by the supplied game backend; no driver is installed or bundled here. Local tests are not live-game validation.

No RPC or automatic application updater is included. This repository contains compiled runtime downloads and installer code only. Private C++ source, signing credentials and personal licence files are not hosted here. Original ACK/Jatos and third-party credits are retained in the runtime notices.
