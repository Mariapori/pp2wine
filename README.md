# Pro Pilkki 2 — Linux Flatpak

Unofficial Flatpak wrapper for [Pro Pilkki 2](https://www.propilkki.net/), the classic Finnish ice fishing simulator by Procyon Products. Runs the Windows version seamlessly on Linux via Wine.

## ✨ Features

- **Zero configuration** — just install and play
- **Automatic setup** — downloads and installs the game on first launch
- **Wine included** — uses the official [org.winehq.Wine](https://flathub.org/apps/org.winehq.Wine) Flatpak as base
- **Silent install** — NSIS installer runs in the background

## 📦 Install from build artifact

1. Download `ProPilkki2.flatpak` from [GitHub Actions](../../actions)
2. Install it:
   ```bash
   flatpak install ProPilkki2.flatpak
   ```
3. Launch:
   ```bash
   flatpak run net.propilkki.ProPilkki2
   ```

## 🔨 Build from source

### Prerequisites

```bash
flatpak install flathub org.freedesktop.Sdk//25.08
flatpak install flathub org.freedesktop.Platform//25.08
flatpak install flathub org.winehq.Wine//stable-25.08
```

### Build & install

```bash
flatpak-builder --user --install --force-clean build-dir net.propilkki.ProPilkki2.yml
```

### Run

```bash
flatpak run net.propilkki.ProPilkki2
```

## 🎮 How it works

```
First launch:
  1. Initializes Wine prefix
  2. Downloads PP2setup.exe (~99 MB) from propilkki.ddns.net
  3. Runs silent NSIS install (wine PP2setup.exe /S)
  4. Launches ProPilkki2.exe

Subsequent launches:
  → Launches ProPilkki2.exe directly
```

## 📁 Project structure

```
├── net.propilkki.ProPilkki2.yml          # Flatpak manifest
├── pp2-launcher.sh                       # Download/install/launch script
├── net.propilkki.ProPilkki2.desktop      # Desktop entry
├── net.propilkki.ProPilkki2.metainfo.xml # AppStream metadata
├── icons/
│   └── net.propilkki.ProPilkki2.png      # App icon (from ProPilkki2.exe)
└── .github/workflows/
    └── build.yml                         # CI: builds Flatpak bundle
```

## ⚠️ Notes

- **Network required on first launch** to download the game installer
- **Not affiliated** with Procyon Products — this is an unofficial community packaging
- Pro Pilkki 2 is **freeware**, but all rights belong to Procyon Products

## 📄 License

The Flatpak packaging files in this repository are licensed under [MIT](LICENSE). Pro Pilkki 2 itself is proprietary freeware by Procyon Products.
