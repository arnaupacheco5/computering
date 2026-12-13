# App set (Navi + Tessar)

Both computers should always have the same app set. This is the keep list. Anything installed that isn't here is junk/experiments and doesn't matter.

Both run Ubuntu (GNOME) since 2026-12-02.

## Flatpaks (Flathub)
| App | Flatpak ID | Notes |
|---|---|---|
| Thunderbird | `org.mozilla.thunderbird` | domain email |
| Obsidian | `md.obsidian.Obsidian` | syncs via Syncthing |
| Rufin | `app.rufin.rufin` | music player, syncs with Jellyfin (old notes wrongly said `io.github.screwys.Rufin`) |
| Discord | `com.discordapp.Discord` | |
| FileZilla | `org.filezillaproject.Filezilla` | |
| Audacity | `org.audacityteam.Audacity` | |
| OBS Studio | `com.obsproject.Studio` | |
| GIMP | `org.gimp.GIMP` | |
| Gear Lever | `it.mijorus.gearlever` | for the occasional AppImage |
| Kdenlive | `org.kde.kdenlive` | video editing |
| qBittorrent | `org.qbittorrent.qBittorrent` | |
| Constrict | `io.github.wartybix.Constrict` | |
| OrcaSlicer | not recorded | 3D printer (Anycubic Kobra 3 V2 Combo) now works in it |

## Added with the Ubuntu setup (install method / ID not recorded)
ZapZap (WhatsApp client), Planify (tasks), GNOME Tweaks, Pika Backup (unused for now), Syncthing Tray, Trayscale (Tailscale tray), Extension Manager. Only GNOME extension: GSConnect (KDE Connect for GNOME).

## Not flatpaks, on purpose
- **Bazaar** (flatpak store app): from apt, because the flatpak version doesn't work properly.
- **Syncthing**: Ubuntu software center deb "Start Syncthing", not flatpak (the flatpak can't reach other apps' data, e.g. Minecraft worlds).
- **VS Code**: from Microsoft's own repo (.deb), so add that repo first. Plus the Claude Code extension.
- **Steam**: not a flatpak (flatpak needs manual access to external drives and isn't officially supported). Ubuntu install method not recorded.
- **Firefox**: Ubuntu's default.
- **Amber Video Editor** (Olive fork): AppImage from its GitHub, via Gear Lever, "just in case".
- **Premiere Pro / Photoshop**: Wine via Neutron Collider (neutronproject.org). Installer on Cobblestone `archive/Software/Programs`.
- **KeePassXC**: on Tessar, method not recorded.
- **Tailscale**: on Tessar, method not recorded.

## Don't bother
- Ladybird (only a browser flatpakref), Zen, Equibop, Chatterino, Inkscape, Tauon, Finamp, Supersonic, Boatswain, OpenDeck, Prism, JDownloader, Dolphin Emulator, extra GNOME/KDE runtimes.
- Anycubic Slicer Next: no longer needed (OrcaSlicer works). If ever needed again, the preferred source is https://github.com/develonrails/anycubic-slicer-next/releases (fallback copy on Cobblestone `archive/Software/Programs`).
- No Stream Deck. If one is ever bought, StreamController is the preferred tool.
