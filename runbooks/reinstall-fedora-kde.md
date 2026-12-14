# Fedora KDE reinstall runbook (Tessar laptop, and Navi when it moves back)

Last revised: 2026-12-13. Tessar runs Fedora KDE since 2026-12-13; Navi is still Ubuntu GNOME (`reinstall-ubuntu.md`) but will most likely move back to Fedora KDE, so this runbook and script are written for both. Both keep the same app set and setup (equilibrium): the flatpak list lives in `scripts/flatpaks.txt` and both setup scripts read it.

## Before wiping
- Check `topics/accounts.md` so you know what to sign back into.
- Anything not in the Filestuffs/Obsidian Syncthing folders should be on Cobblestone.

## 0. Installer
- Fedora KDE Plasma Desktop edition. Installed Fedora 45 on 2026-12-13.
- Turn on sshd so Claude can reach it: `sudo systemctl enable --now sshd` (Fedora ships it off). Done on Tessar 2026-12-13.
- Set the hostname to the machine name (`tessar` / `navi`) so `apv@<name>.local` works (check with `hostnamectl`; fix with `sudo hostnamectl hostname <name>`).
- Make sure virtualization is enabled in BIOS/UEFI for KVM (Intel VT-x on Tessar, AMD-V/SVM on Navi).
- Then from the other machine: `ssh-copy-id apv@<name>.local` so Claude can SSH in.

## 1. Settings
- Nothing changed from defaults yet. If any setting gets changed, log it here.
- For reference, the old Debian KDE tweaks (NOT re-applied unless Arnau says so): scaling 125%, faster touchpad, natural scrolling, tap-to-click off, two-finger right click, trackpoint acceleration none, fingerprint enrolled. See `archive/tessar-debian-kde.md`.

## 2. Install everything
- `git clone https://github.com/arnaupacheco5/computering && bash computering/scripts/fedora-kde-setup.sh` (as your user, not sudo). Safe to re-run. Needs `scripts/flatpaks.txt` next to it.
- What it does:
  - Full `dnf upgrade --refresh` first (a fresh install is behind; see LOG 2026-12-14).
  - dnf: flatpak, KDE Connect, Syncthing, **Kup (`kup-backup`) + `bup` + `rsync`** for the Backups page, `cifs-utils` (to mount Cobblestone).
  - Syncthing as a systemd user service (starts at login on its own; no "Start Syncthing" launcher needed).
  - KVM: `@virtualization` group + swtpm, libvirt sockets, user in `libvirt` group, default NAT network autostarted, `virt-host-validate` check. Don't enable the old `libvirtd.service` on Fedora.
  - Steam from **RPM Fusion nonfree** via dnf (enables RPM Fusion free+nonfree first). Not flatpak.
  - Navi only (detected): Nvidia driver `akmod-nvidia` from RPM Fusion. With Secure Boot on it creates a signing key and asks for a one-time password; reboot and on the blue MOK screen pick Enroll MOK > Continue > Yes > that password. Check with `nvidia-smi`. If the update brought a new kernel, the script skips Nvidia and tells you to reboot and re-run it, so the module is built for the kernel you actually boot. Navi notes: Steam library split (CS2 on SSD, rest on the HDD under /mnt) is set by hand in Steam.
  - VS Code from Microsoft's RPM repo (`/etc/yum.repos.d/vscode.repo`), updates come with normal system updates.
  - Merkuro (KDE calendar) via dnf, since Fedora KDE ships no calendar app.
  - Tailscale (official installer).
  - Flathub (user scope) + every flatpak in `scripts/flatpaks.txt`.
  - Swaps Fedora's Firefox RPM for the Firefox flatpak (same as Navi), only after the flatpak is installed.
  - Pins the taskbar apps (`scripts/kde-taskbar.sh`, list in `topics/taskbar.md`). Re-run that script alone after installing VS Code/Premiere so they get pinned too.
- Dropped vs. Ubuntu: GNOME Tweaks, GSConnect, Extension Manager (KDE Connect is built in), Bazaar (Discover is KDE's store; Bazaar isn't packaged for Fedora anyway).

## 3. Manual steps after the script
1. Log out and back in (libvirt group). On Navi reboot instead (Nvidia driver + MOK enrollment).
2. Tailscale: `sudo tailscale up --qr`, scan from phone, then `sudo tailscale set --operator=$USER`.
3. Syncthing: open Syncthing Tray (or http://127.0.0.1:8384). Add Cobblestone by device ID (tick Introducer), accept Filestuffs and Obsidian.
4. KDE Connect: System Settings > KDE Connect, pair with Navi and the phone.
5. Backups (Kup), see section 4.
6. Amber Video Editor (AppImage, https://github.com/baptisterajaut/amber/releases): prefer 1.x. Open with Gear Lever, move to app menu. Copy on Cobblestone (archive/Software/Programs).
7. VS Code: install the Claude Code extension (Ctrl+Shift+X, "Claude Code" by Anthropic) and the CLI (`curl -fsSL https://claude.ai/install.sh | bash`), as in `archive/tessar-debian-kde.md`.
8. Sign back in: Thunderbird, Discord, Rufin/Jellyfin, ZapZap (scan QR), Proton VPN, Steam, Firefox (new flatpak profile: Firefox Sync + Proton Pass).
9. virt-manager: should connect to "QEMU/KVM" by itself.

## 4. Backups with Kup (System Settings > Backups)
Kup has two modes, each uses one tool:
- **Versioned backup** (uses `bup`): keeps old versions, you can go back to any past backup. Recommended.
- **Synchronized folders** (uses `rsync`): just a mirror of the folders, no history.

Destination: **Cobblestone** (decided 2026-12-13), but setting it up is postponed: Arnau will do it later together with fixing Seedvault on the phone. For now the script only makes the Backups page show up and work. Steps for later:

1. System Settings > Backups. Tick **Backups Enabled** at the top.
2. **Add New** plan, give it a name (e.g. "Tessar home").
3. **Backup Type**: Versioned backup.
4. **Sources**: tick your home folder, then untick the junk (TODO confirm with Arnau): `.cache`, `Downloads`, `.local/share/Steam`, `.local/share/libvirt` (VM disks), `.var/app/*/cache`. Filestuffs/Obsidian can stay ticked (cheap, gives history) or be unticked since Syncthing already has them.
5. **Destination**:
   - USB drive: choose "External Storage" and pick the drive while it's plugged in. Kup runs when it's connected.
   - Cobblestone: choose "Filesystem Path" and pick the mounted share folder (see below).
6. **Schedule**: "Active usage time" ~1 hour, or "Interval" daily. Tick "Ask for confirmation" off.
7. **Advanced**: tick "Verify integrity" and "Generate recovery information" (versioned mode only).
8. Apply. The Kup icon in the system tray shows status; right-click > "Save new backup now" to run one by hand. Restore with right-click > "Show files".

Mounting Cobblestone for Kup (Kup needs a real folder, not a Dolphin `smb://` link). TODO once share name and SMB user are known:
- Credentials file `/etc/cobblestone-smb` (mode 600) with `username=...` and `password=...`.
- `/etc/fstab` line: `//cobblestone/<share> /mnt/cobblestone cifs credentials=/etc/cobblestone-smb,uid=apv,gid=apv,nofail,_netdev,x-systemd.automount,x-systemd.idle-timeout=300 0 0`
- `sudo mkdir -p /mnt/cobblestone && sudo systemctl daemon-reload`, then Kup destination `/mnt/cobblestone/Backups/Tessar`.
