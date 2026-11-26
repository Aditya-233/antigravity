# Google Antigravity — Arch Linux Pacman Repository

Automated Arch Linux binary repository for **Google Antigravity** (`antigravity`), pulling releases directly from [antigravity.google/download](https://antigravity.google/download?os=linux) with custom Wayland/VAAPI launcher flags baked into `/usr/bin/antigravity`.  
Maintained with automated GitHub Actions running official Arch Linux `makepkg`.

---

## How to Enable in Pacman

Add the following to your `/etc/pacman.conf`:

```ini
[custom-antigravity]
SigLevel = Optional TrustAll
Server = https://github.com/Aditya-233/antigravity/releases/download/repo
```

Then update pacman databases and install:

```bash
sudo pacman -Syu
sudo pacman -S antigravity
```

---

## Automated Updates

Daily at `06:00 UTC` (or on manual workflow dispatch):
1. GitHub Actions checks `https://antigravity.google/download?os=linux` for the latest `linux-x64/Antigravity.tar.gz` version and build ID.
2. When a new version is published, it updates `PKGBUILD` (including `b2sums`), commits to `main`, and builds the `.pkg.tar.zst` package using `makepkg` inside an `archlinux:latest` container.
3. It updates the Pacman repository database (`custom-antigravity.db.tar.gz`) with `repo-add` and publishes it to the `repo` release.

Your system receives updates automatically whenever you run `sudo pacman -Syu`.
