# Log

Dated log of what was done and fixed. Newest first. Keep adding to it.

## 2026-12-14
- Navi reinstalled with Fedora 45 KDE (by Arnau, not reported beforehand). Ran `fedora-kde-setup.sh` v4: the Nvidia step failed. Cause: the system was half-updated (new kernel 7.3.8 installed but running 7.2.11; `zstd` tool 1.5.7 vs `libzstd` 1.6.0) so dracut couldn't build the 7.3.8 initramfs and akmods had no kernel-devel for 7.2.11. Recovery given: don't reboot, `dnf upgrade --refresh`, build akmods for the newest kernel, `dracut --regenerate-all --force`, then reboot + enroll MOK. Result: `zstd`/`libzstd` both 1.6.0 after the upgrade, initramfs rebuilt for 7.2.11 and 7.3.8, Nvidia 620.85.02 built for 7.3.8 (the 7.2.11 build error is expected, no kernel-devel for it). After reboot: black screen + cursor (plasmashell dead, KWin alive). Cause: GRUB booted the OLD kernel 7.2.11 (no Nvidia module -> nouveau + zink on 4K, Plasma chokes), probably because the 7.3.8 install had failed earlier. Fix: `grubby --set-default` to 7.3.8, check MOK with `sudo mokutil --test-key`, reboot. Outcome: works (Plasma on Nvidia 620.85.02, kernel 7.3.8). Script now runs `grubby --set-default` to the kernel it built the driver for. Note: Arnau's reference was NVIDIA's own repo guide (nvidia-open + DKMS); we use RPM Fusion akmod instead. Never mix the two. Navi's repo copy is a downloaded zip at `~/Escriptori/computering-main`, not a git clone.
- Script v5: full `dnf upgrade --refresh` first; Nvidia step only builds when running the newest kernel (else asks to reboot and re-run), with matching `kernel-devel`.

## 2026-12-13
- Added Cameractrls (`hu.irl.cameractrls`) to the shared flatpak list. Fedora script v4 now also fits Navi (Nvidia akmod + Secure Boot key when an Nvidia GPU is found), since Navi will most likely go back to Fedora KDE and both machines must stay in equilibrium.
- Tessar reinstalled with Fedora KDE (by Arnau). Added `scripts/fedora-kde-setup.sh` and `runbooks/reinstall-fedora-kde.md`: dnf instead of apt, Steam via dnf from RPM Fusion nonfree, `@virtualization` for KVM, Kup backups (`kup-backup` + `bup` + `rsync`; Fedora doesn't preinstall Kup, Debian did), Firefox RPM swapped for the flatpak, GNOME bits dropped (KDE Connect built in). Kup backups will go to Cobblestone, but that's postponed until Seedvault on the phone gets fixed too.
- Fedora script v3 also installs VS Code (Microsoft RPM repo) and Merkuro (KDE calendar), Arnau said yes to both.
- Tessar: Arnau ran an early version of the Fedora script; Navi's SSH key copied to Tessar; Claude pinned the taskbar over SSH from Navi (14 apps; Calendar, VS Code, Premiere pending).
- Taskbar pin list recorded (`topics/taskbar.md`) and scripted for KDE (`scripts/kde-taskbar.sh`, called by the Fedora script).
- Flatpak list moved to `scripts/flatpaks.txt`, shared by the Ubuntu (v8) and Fedora scripts so the app set can't drift. Extension Manager stays Ubuntu-only.
- Moved the old Claude project notes into this repo (machines/, topics/, runbooks/, preferences.md, CLAUDE.md), plus the Ubuntu setup script (`scripts/ubuntu-setup.sh`, v7) and both runbooks (Debian one archived).
- Recorded SSH access: user `apv`, `<name>.local` on LAN, `<name>` over Tailscale.

## 2026-12-02
- Installed Ubuntu (GNOME) on Navi (replacing Fedora 44 KDE) and on Tessar (replacing Debian 13 + KDE). Navi got the minimal Ubuntu by accident. Nvidia drivers installed themselves on Navi.
- Set both up with `scripts/ubuntu-setup.sh` v7: apt basics, Bazaar, KVM/virt-manager, Tailscale, all flatpaks (user scope), Firefox snap swapped for the flatpak, GSConnect. Amber AppImage by hand.
- Printer now works in OrcaSlicer, Anycubic Slicer Next dropped.

## 2026-11-24
- Reinstalled Debian 13 + KDE on Tessar on a single partition (was separate / and /home).
