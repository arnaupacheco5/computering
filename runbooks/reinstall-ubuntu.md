# Reinstall runbook: Ubuntu (GNOME), Navi or Tessar

Skeleton. Go straight to the end result. When a step is figured out, write it here as the final working version.

> **TODO:** the old project's one-command setup script (`claude/ubuntu-setup-script.md`, apt + flatpaks) was not imported. Paste it into `scripts/` and link it here.

## Before wiping
- [ ] Check `topics/accounts.md` so you know what to sign back into.
- [ ] Make sure anything not in Filestuffs/Obsidian Syncthing folders is on Cobblestone.
- [ ] Navi: big local folders (Ongoing Projects, Downloads, Steam library on SSD) are handled.

## Install
- [ ] Install **full** (not reduced/minimal) Ubuntu with GNOME. Navi ended up on the minimal install by accident on 2026-12-02.
- [ ] Navi: Nvidia drivers installed themselves automatically last time. Check they're in.
- [ ] Apply updates, reboot.

## Base setup
- [ ] Install Bazaar from apt (store app; the flatpak doesn't work properly).
- [ ] Install Syncthing from the software center deb "Start Syncthing". Add Cobblestone by device ID, mark it Introducer. Share Filestuffs and Obsidian.
- [ ] Password manager first (KeePassXC; Proton Pass in Firefox until the migration is done).
- [ ] Sign into Firefox (bookmarks sync), add extensions: uBlock Origin, Don't Accept WebP, Video DownloadHelper, Proton Pass.

## Apps
- [ ] Flatpaks from `topics/apps.md` (one `flatpak install flathub ...` line).
- [ ] VS Code: add Microsoft's repo, install the .deb, add the Claude Code extension.
- [ ] Steam (not flatpak). Navi: CS2 etc. on SSD, rest on the HDD under /mnt.
- [ ] Gear Lever -> Amber AppImage from its GitHub.
- [ ] Neutron Collider -> Premiere Pro / Photoshop, installer from Cobblestone `archive/Software/Programs`.
- [ ] GNOME: Tweaks, Extension Manager, GSConnect. Pair with phone and the other computer.
- [ ] Tessar: Tailscale (QR login from phone, set operator to the user) + Trayscale.

## Laptop settings (Tessar)
Debian/KDE-era values, re-check on GNOME: scaling 125%, faster touchpad, natural scrolling, tap-to-click off, two-finger right click, trackpoint acceleration none, enroll fingerprint.

## Accounts
- [ ] Thunderbird: domain email. Then "Export to Mobile" for K-9 Mail on the phone if needed.
- [ ] Discord, WhatsApp (ZapZap), Gmail/YouTube, Proton (until migrated).

## After
- [ ] Log the reinstall in `LOG.md`.
