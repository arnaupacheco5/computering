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
- **Ubuntu (GNOME), regular install**, installed by Arnau 2026-12-17, replacing Fedora 45 KDE. Why: Arnau likes GNOME and Ubuntu ships it sane, and some apps only support Ubuntu.
- **Main machine for now** (2026-12-17), used with a dock while Navi sits unplugged.
- VS Code: installed as a snap by Arnau (2026-12-17). Fine for now.
- Setup: `scripts/ubuntu-setup.sh` (see `runbooks/reinstall-ubuntu.md`). TODO: not run yet / state not reported.
- SSH: Ubuntu doesn't ship sshd; the script (v9) installs `openssh-server`. TODO: confirm.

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
- 2026-12-17: using Tessar docked as the main machine anyway. Arnau: hates Thunderbolt docks, but hates keeping two systems in sync even more. Dock model: not recorded.
- Account order on a fresh install: password manager first, then other accounts, using passkeys.

## History
- **Fedora 45 KDE, 2026-12-13 to 2026-12-17:** set up with an early `scripts/fedora-kde-setup.sh` (all shared flatpaks, Steam via dnf/RPM Fusion, Kup+bup, Syncthing, Tailscale). sshd enabled. Taskbar pinned over SSH from Navi with `kde-taskbar.sh`. Navi's SSH key authorized (gone with the reinstall). Kup to Cobblestone was postponed.
- **Ubuntu (GNOME), 2026-12-02 to 2026-12-13:** set up with `scripts/ubuntu-setup.sh` v7, no GNOME settings changed. KVM/virt-manager from apt. GSConnect instead of KDE Connect.
- **Debian 13 trixie + KDE (until 2026-12-02):** kernel 6.12, Plasma 6.3.6 on KWin Wayland, Breeze light, Noto Sans 10pt, Konsole, bash. Chose Debian because stock-feeling and reasonably up to date; used Fedora before but kept hitting RAM management problems (back on Fedora KDE since 2026-12-13 anyway).
- Storage: originally separate `/` 18.45 GiB and `/home` 201.91 GiB ext4, 12.40 GiB swap. Reinstalled Debian 2026-11-24 on a single partition; data safety relies on Syncthing and the NAS.
- Debian installer: left the root password empty so the user gets sudo.
- Debian/KDE post-install settings: display scaling 125% (115% looked blurry), faster touchpad, natural scrolling, tap-to-click off, two-finger right click, trackpoint acceleration none, fingerprint enrolled. Flatpak enabled via Discover > Settings > Missing Backends, Flathub default. Syncthing from Debian packages (Start Syncthing + Web UI) because the flatpak can't reach other apps' data (e.g. Minecraft worlds). Wallpaper "Diposit Landscape" with yellow color theme.
- Old Debian/KDE runbook: `runbooks/archive/tessar-debian-kde.md`.
