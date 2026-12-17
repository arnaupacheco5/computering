# Ubuntu reinstall runbook (Tessar and Navi, GNOME)

> Current runbook for BOTH machines again (2026-12-17). Tessar was on Fedora KDE 2026-12-13 to 2026-12-17 and came back; Navi follows. Used for both 2026-12-02 to 2026-12-13 too.

Last revised: 2026-12-02. Replaces the Debian/KDE one (`archive/tessar-debian-kde.md`) and the old Fedora setup for Navi. Both machines run the same app set.

## Before wiping
- Check `topics/accounts.md` so you know what to sign back into.
- Anything not in the Filestuffs/Obsidian Syncthing folders should be on Cobblestone.

## 0. Installer
- Choose the REGULAR installation, not the minimal one (the regular one includes the default GNOME apps: LibreOffice, Calculator, Calendar, etc.). Navi was accidentally installed minimal once and the missing apps were added by hand as flatpaks.
- SSH: the script installs `openssh-server` (Ubuntu doesn't ship it), so Claude can reach `apv@<name>.local`. Set the hostname to the machine name if the installer didn't (`hostnamectl`).
- Nvidia drivers install themselves automatically on Ubuntu (nothing to do on Navi).
- Make sure virtualization is enabled in BIOS/UEFI (AMD-V/SVM on Navi, Intel VT-x on Tessar) for KVM.

## 1. Settings
- No GNOME/system settings were changed from the defaults. Nothing to reproduce here. The old KDE tweaks (scaling, touchpad, etc.) were NOT carried over.
- If any setting ever gets changed, log it here.

## 2. Install everything
- Run `bash scripts/ubuntu-setup.sh` from this repo (keep a copy on Cobblestone, together with `scripts/flatpaks.txt`, which it reads). Safe to re-run.
- It installs: apt packages (flatpak, syncthing, gnome-tweaks, gsconnect, bazaar), KVM/libvirt/virt-manager (apt, user added to libvirt + kvm groups, default NAT network autostarted), Tailscale (official installer), Flathub (user scope) and all flatpaks.
- It also replaces Ubuntu's Firefox snap with the Firefox flatpak (removes the snap and the firefox stub deb, sets the flatpak as default browser). The snap removal keeps an automatic data snapshot for about 31 days.
- Bazaar comes from apt, NOT flatpak (the flatpak version doesn't work properly). The apt package is named `bazaar`.
- virt-manager is from apt, not flatpak, because it needs the system libvirt.
- Anycubic Slicer Next is no longer needed: OrcaSlicer (flatpak) works with the printer.

## 3. Manual steps after the script
1. Log out and back in (enables the GSConnect extension and the libvirt/kvm groups).
2. Tailscale: `sudo tailscale up --qr`, scan from phone, then `sudo tailscale set --operator=$USER`.
3. Syncthing: open "Start Syncthing" then "Syncthing Web UI". Add Cobblestone by device ID (tick Introducer), accept Filestuffs and Obsidian.
4. Amber Video Editor (AppImage, https://github.com/baptisterajaut/amber/releases): prefer a 1.x release (2.0 is pre-alpha). Open with Gear Lever, move to app menu. Keep a copy on Cobblestone (archive/Software/Programs).
5. Sign back in: Thunderbird, Discord, Rufin/Jellyfin, ZapZap (scan QR), Proton VPN, and Firefox (the flatpak Firefox is a NEW profile: sign into Firefox Sync and Proton Pass again).
6. virt-manager: open it, it should connect to "QEMU/KVM" by itself. VM disk images and ISOs are not backed up by the script; keep ISOs on Cobblestone.

## Not covered by the Ubuntu script or runbook yet (TODO, ask Arnau)
These were in the Debian runbook or older notes but nothing says how they're done on Ubuntu:
- Steam (not a flatpak; Navi: CS2 on SSD, rest on HDD under /mnt).
- VS Code (Microsoft .deb) + Claude Code extension, and the Claude Code CLI.
- Adobe via Neutron Collider (AppImage via Gear Lever, Premiere installer from Cobblestone).
- Thunderbird calendar/contacts via Cobblestone over Tailscale (see the Debian runbook).
- Firefox extensions: Don't Accept WebP, uBlock Origin, Video DownloadHelper, Proton Pass.
- Cobblestone SMB share (Dolphin is gone on GNOME; Files probably).
