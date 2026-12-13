# Tessar (laptop)

Former daily driver. Now used for YouTube in bed, for taking along on computer repair jobs for other people, and for emergency video editing. Should be set up like Navi.

## Hardware
- ThinkPad X13 Gen 2i (model 20WLS6MC00)
- CPU: Intel Core i5-1145G7, iGPU Intel Iris Xe
- RAM: 15.34 GiB
- Display: 13" 1920x1200

## Access
- SSH: `apv@tessar.local` on the LAN, `apv@tessar` over Tailscale.

## Current OS
- **Ubuntu (GNOME)**, installed 2026-12-02, replacing Debian 13 + KDE.
- Set up with `scripts/ubuntu-setup.sh` (see `runbooks/reinstall-ubuntu.md`). No GNOME settings changed from defaults; old KDE tweaks not carried over.
- KVM/libvirt/virt-manager installed (needs virtualization enabled in BIOS/UEFI).

## Apps
Same set as Navi, see `topics/apps.md`. Tessar-specific notes:
- KeePassXC (flatpak, on both machines) with a master password (no fingerprint unlock on Linux).
- Steam "just in case".
- Adobe apps via the Neutron Collider AppImage, with the Premiere Pro installer from the NAS (Cobblestone `archive/Software/Programs`).
- Tailscale (on both machines via the setup script): QR login from phone, operator set to the user; may become a plain WireGuard config later. Trayscale is the tray app.
- Syncthing: Cobblestone added by device ID manually (not auto-discovered) and marked Introducer.
- KDE Connect paired with Navi and the phone (on GNOME: GSConnect).

## Wishes
- Eventually wants the lightest, most compact, cheap laptop. Dislikes Thunderbolt docks.
- Account order on a fresh install: password manager first, then other accounts, using passkeys.

## History
- **Debian 13 trixie + KDE (until 2026-12-02):** kernel 6.12, Plasma 6.3.6 on KWin Wayland, Breeze light, Noto Sans 10pt, Konsole, bash. Chose Debian because stock-feeling and reasonably up to date; used Fedora before but kept hitting RAM management problems.
- Storage: originally separate `/` 18.45 GiB and `/home` 201.91 GiB ext4, 12.40 GiB swap. Reinstalled Debian 2026-11-24 on a single partition; data safety relies on Syncthing and the NAS.
- Debian installer: left the root password empty so the user gets sudo.
- Debian/KDE post-install settings: display scaling 125% (115% looked blurry), faster touchpad, natural scrolling, tap-to-click off, two-finger right click, trackpoint acceleration none, fingerprint enrolled. Flatpak enabled via Discover > Settings > Missing Backends, Flathub default. Syncthing from Debian packages (Start Syncthing + Web UI) because the flatpak can't reach other apps' data (e.g. Minecraft worlds). Wallpaper "Diposit Landscape" with yellow color theme.
- Old Debian/KDE runbook: `runbooks/archive/tessar-debian-kde.md`.
