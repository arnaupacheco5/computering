# App set (Navi + Tessar)

Both computers should always have the same app set. This is the keep list. The flatpaks are in ONE shared file, `scripts/flatpaks.txt`, read by both `scripts/ubuntu-setup.sh` (Navi) and `scripts/fedora-kde-setup.sh` (Tessar). Anything installed that isn't here is junk/experiments and doesn't matter. **When adding/removing an app, change it here AND in `scripts/flatpaks.txt` (or the distro script for non-flatpaks).**

Tessar: Ubuntu GNOME again since 2026-12-17 (Fedora KDE 2026-12-13 to 2026-12-17). Navi: going to Ubuntu GNOME too (decided 2026-12-17). The Fedora KDE column below is history, kept in case.

## Flatpaks (Flathub, user scope)
| App | Flatpak ID | Notes |
|---|---|---|
| Gear Lever | `it.mijorus.gearlever` | AppImages (e.g. Amber) |
| Extension Manager | `com.mattjakeman.ExtensionManager` | GNOME only (Navi); added by the Ubuntu script, not in `flatpaks.txt` |
| Pika Backup | `org.gnome.World.PikaBackup` | unused for now |
| Syncthing Tray | `io.github.martchus.syncthingtray` | |
| Trayscale | `dev.deedles.Trayscale` | Tailscale tray |
| Planify | `io.github.alainm23.planify` | tasks |
| ZapZap | `com.rtosta.zapzap` | WhatsApp |
| OrcaSlicer | `com.orcaslicer.OrcaSlicer` | 3D printer (Anycubic Kobra 3 V2 Combo), replaces Anycubic Slicer Next |
| qBittorrent | `org.qbittorrent.qBittorrent` | |
| GitHub Desktop | `io.github.shiftey.Desktop` | |
| Proton VPN | `com.protonvpn.www` | |
| HandBrake | `fr.handbrake.ghb` | |
| Constrict | `io.github.wartybix.Constrict` | video compressor |
| Firefox | `org.mozilla.firefox` | replaces the Ubuntu snap / Fedora RPM (scripts remove those once the flatpak is in) |
| Thunderbird | `org.mozilla.thunderbird` | domain email |
| Obsidian | `md.obsidian.Obsidian` | syncs via Syncthing |
| Rufin | `app.rufin.rufin` | Jellyfin music (old notes/Debian runbook said `io.github.screwys.Rufin`, wrong) |
| Discord | `com.discordapp.Discord` | |
| FileZilla | `org.filezillaproject.Filezilla` | |
| Audacity | `org.audacityteam.Audacity` | |
| OBS Studio | `com.obsproject.Studio` | |
| GIMP | `org.gimp.GIMP` | |
| Kdenlive | `org.kde.kdenlive` | video editing |
| KeePassXC | `org.keepassxc.KeePassXC` | master password, no fingerprint on Linux |
| Cameractrls | `hu.irl.cameractrls` | webcam settings (focus, exposure, etc.), added 2026-12-13 |

## Distro packages / other, on purpose
| What | Ubuntu (Navi) | Fedora KDE (Tessar) |
|---|---|---|
| Syncthing | `syncthing` apt ("Start Syncthing" launcher) | `syncthing` dnf, systemd user service |
| Phone/desktop link | GSConnect (apt) | KDE Connect (built in, `kde-connect`) |
| App store | Bazaar (apt) | Discover (built in) |
| Tweaks | GNOME Tweaks (apt) | n/a |
| KVM / virt-manager | apt packages below | `@virtualization` group + `swtpm` |
| Steam | not scripted (TODO) | `steam` dnf from RPM Fusion nonfree |
| Calendar | GNOME Calendar (default) | Merkuro (`merkuro` dnf) |
| VS Code | Tessar: snap, installed by hand 2026-12-17 (notes said Microsoft .deb; not scripted) | Microsoft RPM repo, scripted |
| Backups | Pika Backup flatpak (unused) | Kup = System Settings > Backups (`kup-backup` + `bup` + `rsync`) |
| Tailscale | official installer | official installer |

Details (Ubuntu unless noted):
- **Flatpak remotes** (user scope): Flathub, plus **FlatPark** (`https://dl.flatpark.org/flatpark.flatpakrepo`, added 2026-12-17 at Arnau's request). No apps from FlatPark yet. TODO: what it is and why, from Arnau.
- **Syncthing** (`syncthing` apt: gives "Start Syncthing" + "Syncthing Web UI"). Not flatpak: it can't reach other apps' data (e.g. Minecraft worlds).
- **Bazaar** (`bazaar` apt): store app; the flatpak version doesn't work properly.
- **GNOME Tweaks**, **GSConnect** (`gnome-tweaks`, `gnome-shell-extension-gsconnect` apt). GSConnect is the only GNOME extension.
- **KVM / virt-manager** (`qemu-system-x86 libvirt-daemon-system libvirt-clients virt-manager`, extras `ovmf swtpm cpu-checker`). virt-manager needs the system libvirt, so not flatpak.
- **Tailscale**: official installer.
- **Amber Video Editor** (Olive fork): AppImage from https://github.com/baptisterajaut/amber/releases, prefer 1.x (2.0 is pre-alpha), via Gear Lever. Copy on Cobblestone.

## Wanted but not in the Ubuntu script (TODO: confirm how/whether they're installed now)
- **Steam**: not a flatpak (flatpak needs manual access to external drives, not officially supported). Tessar/Fedora: scripted via dnf + RPM Fusion since 2026-12-13. Navi/Ubuntu: still TODO.
- **VS Code**: Microsoft's .deb (adds its own apt repo) + Claude Code extension. Plus the Claude Code CLI.
- **Premiere Pro / Photoshop**: Wine via Neutron Collider AppImage (neutronproject.org) through Gear Lever, installer from Cobblestone `archive/Software/Programs`.

## Don't bother
- Ladybird, Zen, Equibop, Chatterino, Inkscape, Tauon, Finamp, Supersonic, Boatswain, OpenDeck, Prism, JDownloader, Dolphin Emulator, extra runtimes.
- Anycubic Slicer Next: not needed anymore. If ever needed, preferred source https://github.com/develonrails/anycubic-slicer-next/releases (fallback copy on Cobblestone).
- No Stream Deck. If one is ever bought, StreamController is the preferred tool.
