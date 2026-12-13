# App set (Navi + Tessar)

Both computers should always have the same app set. This is the keep list; `scripts/ubuntu-setup.sh` installs it. Anything installed that isn't here is junk/experiments and doesn't matter. **When adding/removing an app, change it here AND in the script.**

Both run Ubuntu (GNOME) since 2026-12-02.

## Flatpaks (Flathub, user scope)
| App | Flatpak ID | Notes |
|---|---|---|
| Gear Lever | `it.mijorus.gearlever` | AppImages (e.g. Amber) |
| Extension Manager | `com.mattjakeman.ExtensionManager` | |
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
| Firefox | `org.mozilla.firefox` | replaces the Ubuntu snap (script removes the snap) |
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

## apt / other, on purpose
- **Syncthing** (`syncthing` apt: gives "Start Syncthing" + "Syncthing Web UI"). Not flatpak: it can't reach other apps' data (e.g. Minecraft worlds).
- **Bazaar** (`bazaar` apt): store app; the flatpak version doesn't work properly.
- **GNOME Tweaks**, **GSConnect** (`gnome-tweaks`, `gnome-shell-extension-gsconnect` apt). GSConnect is the only GNOME extension.
- **KVM / virt-manager** (`qemu-system-x86 libvirt-daemon-system libvirt-clients virt-manager`, extras `ovmf swtpm cpu-checker`). virt-manager needs the system libvirt, so not flatpak.
- **Tailscale**: official installer.
- **Amber Video Editor** (Olive fork): AppImage from https://github.com/baptisterajaut/amber/releases, prefer 1.x (2.0 is pre-alpha), via Gear Lever. Copy on Cobblestone.

## Wanted but not in the Ubuntu script (TODO: confirm how/whether they're installed now)
- **Steam**: not a flatpak (flatpak needs manual access to external drives, not officially supported).
- **VS Code**: Microsoft's .deb (adds its own apt repo) + Claude Code extension. Plus the Claude Code CLI.
- **Premiere Pro / Photoshop**: Wine via Neutron Collider AppImage (neutronproject.org) through Gear Lever, installer from Cobblestone `archive/Software/Programs`.

## Don't bother
- Ladybird, Zen, Equibop, Chatterino, Inkscape, Tauon, Finamp, Supersonic, Boatswain, OpenDeck, Prism, JDownloader, Dolphin Emulator, extra runtimes.
- Anycubic Slicer Next: not needed anymore. If ever needed, preferred source https://github.com/develonrails/anycubic-slicer-next/releases (fallback copy on Cobblestone).
- No Stream Deck. If one is ever bought, StreamController is the preferred tool.
