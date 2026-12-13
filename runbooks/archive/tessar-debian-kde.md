# Tessar reinstall runbook (ThinkPad X13 Gen 2i, Debian 13 + KDE Plasma 6, Wayland)

> **ARCHIVED.** Tessar moved to Ubuntu (GNOME) on 2026-12-02. Current runbook: `../reinstall-ubuntu.md`. Kept for history and for the steps the Ubuntu runbook doesn't cover yet (VS Code, Claude Code, Adobe, Thunderbird calendar). Known stale bit: Rufin's flatpak ID below (`io.github.screwys.Rufin`) is wrong, the real one is `app.rufin.rufin`.

Last revised: 2026-11-24 by Arnau, from the reinstall actually done. Everything below is confirmed.

## 0. Installer
- Leave the root password EMPTY so the installer gives your user sudo. The installer says this, but the text is easy to skip.
- Single partition for / and /home (decided this time). A reinstall therefore wipes everything, so Filestuffs (Syncthing) and Cobblestone (NAS) are the backup. System-wide flatpaks are fine since / isn't a small separate partition.

## 1. System Settings
- Display scaling 125% (115% looked blurry).
- Touchpad: speed a bit faster, natural scrolling ON, tap-to-click OFF, two-finger click = right click.
- Trackpoint acceleration: None.
- Fingerprint: enroll in System Settings. It works out of the box (fprintd comes preinstalled).
- Updates: "Apply system updates - after rebooting".
- KDE Connect: pair with Navi and the phone.

## 2. Flatpak
- Discover > Settings > Missing Backends > enable Flatpak. Log out and in. Enable Flathub and set it as default.

## 3. Syncthing, Tailscale, look
- Syncthing: in Discover install the deb packages "Start Syncthing" and "Syncthing Web UI" (each pulls in the other plus syncthing itself). Deb, NOT flatpak: the flatpak can't reach other apps' data in ~/.var or ~/.local, which makes syncing Minecraft worlds harder.
- Cobblestone does not autodiscover from other devices (unknown why), so add it manually by its device ID (kept out of this public repo: copy it from Cobblestone's Syncthing UI or another device), tick "Introducer". Cobblestone already knows the other devices, so they all get added to Tessar automatically. Then accept the Filestuffs and Obsidian folders.
- Tailscale: run Tailscale's official install command, then `sudo tailscale up --qr` and scan the QR from the phone (the phone already has the password manager, so no password typing on Tessar), then `sudo tailscale set --operator=$USER`. Plan: probably move to a plain WireGuard config later. Do this BEFORE the Thunderbird calendar/contacts step, which reaches Cobblestone through Tailscale.
- Wallpaper "Diposit Landscape"; accent/color theme yellow.

## 4. Apps (all flatpaks unless noted)
- GIMP, Steam (just in case), OBS Studio, Filezilla, KeePassXC, Gear Lever.
- Also installed: Obsidian (synced vault), Discord, Kdenlive (emergency editing).
- Thunderbird (domain email, calendar, contacts):
  - Email: hamburger menu → add account, and just type the domain name; it sets itself up.
  - Calendar and contacts: hamburger menu → add account → http://cobblestone:30027, username apv. The connection goes through Tailscale, so Tailscale must be connected first. (Password: from the password manager, not recorded here.)
  - Phone: K-9 Mail on mobile does NOT auto-set-up from the domain name, so use Thunderbird's "Export to Mobile" QR code and scan it with K-9 instead.
- Rufin (io.github.screwys.Rufin): music player that syncs with the Jellyfin server. Sign in to Jellyfin after installing.
- VS Code: NOT a flatpak. Installed from Microsoft's own .deb, same approach as Navi: download the .deb (64-bit) from code.visualstudio.com, open it to install via Discover; the package adds Microsoft's apt repo itself, so later updates arrive with normal system updates.
- Claude Code extension in VS Code: Ctrl+Shift+X → search "Claude Code" (publisher Anthropic) → Install; reload the window if it doesn't show up. Open a folder, click the Spark icon at the top right of the editor, sign in with the Claude account in the browser (paid plan, no API key). The extension bundles its own CLI for the chat panel.
- Claude Code CLI (separate, for typing `claude` in a terminal): official native installer, `curl -fsSL https://claude.ai/install.sh | bash` (no Node.js needed; installs to ~/.local/bin/claude; auto-updates). After installing, `claude` is not found until ~/.local/bin is on PATH, so add it: `echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc`, then open a new terminal. Check with `claude --version` and `claude doctor`, and run `claude` in a project folder to log in through the browser.
- Anycubic Slicer Next: a flatpak (third-party, not Anycubic's official release). On every reinstall, download the LATEST release from https://github.com/develonrails/anycubic-slicer-next/releases. No updates needed afterwards. The copy saved on Cobblestone in archive/Software/Programs (next to the Adobe installers) is only a fallback in case that release disappears or the site is down. Arnau says this source is better than the old one (github.com/VolIoTinc/anycubicslicernext-flatpak, com.anycubic.AnycubicSlicer); on Navi the old one still works, so leave it alone until Navi is reinstalled, then use the new source.
- KeePassXC: no fingerprint unlock on Linux, so use a master password. Switch from Proton Pass later and move the passkeys over first.
- Adobe: download Collider from neutronproject.org, install the AppImage with Gear Lever, run it. Neutron tells you if a package is missing and installs everything automatically. Get Premiere Pro from the NAS (archive/Software/Programs on Cobblestone).
- NAS: add Cobblestone in Dolphin → Network (SMB). That's how the Premiere installer is reached.

## 5. Accounts (order matters)
1. Password manager first: log into Proton and set up Proton Pass in Firefox (KeePass later).
2. Then the other accounts; passkeys are in use now. Jellyfin login for Rufin goes here too, and the Claude account for Claude Code (VS Code extension and CLI).
3. Firefox extensions, same as Navi: Don't Accept WebP, uBlock Origin, Video DownloadHelper, Proton Pass.
