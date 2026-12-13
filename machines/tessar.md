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
- **Fedora 45 KDE**, installed 2026-12-13, replacing Ubuntu (GNOME). sshd enabled (2026-12-13).
- Setup: `scripts/fedora-kde-setup.sh` (see `runbooks/reinstall-fedora-kde.md`). An early version (v1/v2) was run by Arnau on 2026-12-13 from `~/computering`: all shared flatpaks, Steam, Kup+bup, Syncthing, Tailscale in. VS Code and Merkuro (v3) still to install.
- Taskbar pinned 2026-12-13 over SSH from Navi (`kde-taskbar.sh`); Calendar, VS Code, Premiere skipped until installed.
- SSH key from Navi authorized on Tessar (ssh-copy-id, 2026-12-13).
- Steam via dnf (RPM Fusion nonfree), not flatpak. Firefox: flatpak (RPM removed by the script).
- Backups: Kup (System Settings > Backups). Destination will be Cobblestone; setup postponed (decided 2026-12-13).
- No KDE settings changed from defaults recorded yet.

## Apps
Same set as Navi, see `topics/apps.md`. Tessar-specific notes:
- KeePassXC (flatpak, on both machines) with a master password (no fingerprint unlock on Linux).
- Steam "just in case".
- Adobe apps via the Neutron Collider AppImage, with the Premiere Pro installer from the NAS (Cobblestone `archive/Software/Programs`).
- Tailscale (on both machines via the setup script): QR login from phone, operator set to the user; may become a plain WireGuard config later. Trayscale is the tray app.
- Syncthing: Cobblestone added by device ID manually (not auto-discovered) and marked Introducer.
- KDE Connect paired with Navi and the phone (re-pair after the Fedora reinstall; Navi uses GSConnect on GNOME).

## Wishes
- Eventually wants the lightest, most compact, cheap laptop. Dislikes Thunderbolt docks.
- Account order on a fresh install: password manager first, then other accounts, using passkeys.

## History
- **Ubuntu (GNOME), 2026-12-02 to 2026-12-13:** set up with `scripts/ubuntu-setup.sh` v7, no GNOME settings changed. KVM/virt-manager from apt. GSConnect instead of KDE Connect.
- **Debian 13 trixie + KDE (until 2026-12-02):** kernel 6.12, Plasma 6.3.6 on KWin Wayland, Breeze light, Noto Sans 10pt, Konsole, bash. Chose Debian because stock-feeling and reasonably up to date; used Fedora before but kept hitting RAM management problems (back on Fedora KDE since 2026-12-13 anyway).
- Storage: originally separate `/` 18.45 GiB and `/home` 201.91 GiB ext4, 12.40 GiB swap. Reinstalled Debian 2026-11-24 on a single partition; data safety relies on Syncthing and the NAS.
- Debian installer: left the root password empty so the user gets sudo.
- Debian/KDE post-install settings: display scaling 125% (115% looked blurry), faster touchpad, natural scrolling, tap-to-click off, two-finger right click, trackpoint acceleration none, fingerprint enrolled. Flatpak enabled via Discover > Settings > Missing Backends, Flathub default. Syncthing from Debian packages (Start Syncthing + Web UI) because the flatpak can't reach other apps' data (e.g. Minecraft worlds). Wallpaper "Diposit Landscape" with yellow color theme.
- Old Debian/KDE runbook: `runbooks/archive/tessar-debian-kde.md`.
