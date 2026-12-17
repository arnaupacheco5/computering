# Log

Dated log of what was done and fixed. Newest first. Keep adding to it.

## 2026-12-17
- Tessar reinstalled with Ubuntu (GNOME, regular install) by Arnau, replacing Fedora 45 KDE after 4 days. Reason: likes GNOME, Ubuntu ships it sane, some apps only support Ubuntu. Navi will go Ubuntu too. Tessar is the main machine for now, with a dock, while Navi is unplugged.
- VS Code on Tessar: snap, installed by Arnau.
- Ubuntu script v10: adds the FlatPark flatpak remote (user scope) next to Flathub, as Arnau asked. No apps from it yet.
- Ubuntu script v9: installs and enables `openssh-server`. Ubuntu runbook/script are for both machines again; Fedora runbook/script marked as history.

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
