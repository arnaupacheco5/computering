# Navi (desktop)

Main work computer. User `apv@navi`. Has had many names as hardware upgrades changed its role.

## Hardware
- Board: B450 AORUS PRO
- CPU: Ryzen 5 3600
- RAM: 16 GB
- GPU: Nvidia RTX 2060 Rev. A (needs Nvidia drivers for video and gaming)
- Storage: 500 GB SATA SSD, 500 GB HDD (mounted under /mnt)
- Monitors: 22" 1080p 75 Hz + 27" 4K at 1.5x scaling (4K is primary)
- Network: wired; computer forced to 1 Gbps (see `topics/network.md`)

## Access
- SSH: `apv@navi.local` on the LAN, `apv@navi` over Tailscale.

## Current OS
- **Fedora 45 KDE since 2026-12-14** (Arnau reinstalled it; details of the install not recorded yet, TODO). Nvidia driver: RPM Fusion `akmod-nvidia` (620.85.02 on 2026-12-14), Secure Boot on with akmods MOK key enrolled. Working since 2026-12-14, see LOG. Don't mix in NVIDIA's own repo (nvidia-open/DKMS).
- Earlier plan (2026-12-13): most likely switching back to Fedora KDE, to match Tessar. Use `runbooks/reinstall-fedora-kde.md`; the script handles the Nvidia driver.
- **Ubuntu (GNOME)**, installed 2026-12-02, replacing Fedora 44 KDE.
- Accidentally installed the **reduced/minimal** Ubuntu, so many flatpaks on Navi are experiments or stand-ins for missing default apps. A pasted flatpak list from Navi is NOT a keep list; `topics/apps.md` is.
- Nvidia drivers installed themselves automatically on Ubuntu.
- Set up with `scripts/ubuntu-setup.sh` (see `runbooks/reinstall-ubuntu.md`). No GNOME settings changed from defaults; old KDE tweaks not carried over.
- KVM/libvirt/virt-manager installed (needs virtualization enabled in BIOS/UEFI).

## Apps
Same set as Tessar, see `topics/apps.md`. Navi-specific notes:
- Steam library: games like CS2 on the SSD for quick access, the rest on the HDD under /mnt.
- Premiere Pro and Photoshop run under Wine via Neutron Collider (neutronproject.org): a launcher that manages Wine prefixes and the fixes Adobe apps need. Arnau calls it vibecoded and not great but all-in-one. Only works with specific installer ISOs; prefixes take ~20 GB.
- Thunderbird used for the domain email (also source of the K-9 Mail QR code via "Export to Mobile").
- Firefox extensions: Don't Accept WebP (blocks image/webp), uBlock Origin, Video DownloadHelper ("terrible but they all suck"), Proton Pass (until KeePass switch).
- Accounts logged in: see `topics/accounts.md`.

## Known problems
- Arnau dislikes the machine: loud, big, runs hot.
- **Freezes (Fedora era, status on Ubuntu unknown):** Premiere under Wine, scrolling fast in a bin or having a very large project open could freeze the whole system until a hard power-off. Also froze opening a website with a game while Discord was open (blamed on Fedora memory management). Happened even with the drive nearly empty, so the full disk wasn't the cause.
- **Steam second-drive library (Fedora era, status on Ubuntu unknown):** "Add Drive" picker did nothing, no terminal errors.
- Disk usage in home (Fedora era): ~213 GB "Ongoing Projects" (a couple of video projects, probably shelving, to move to Cobblestone, blocked by the ethernet issue), ~80 GB Downloads (old ISOs to delete plus a Minecraft server backup).

## History
- **Fedora 44 KDE (until 2026-12-02):** Plasma 6.8.2, Wayland, kernel 7.2.x, bash, Konsole. `/` was btrfs 474 GB and 97% full (458 GB used); second ext4 drive (457 GB, 46% used) under /mnt; 24 GB swap. ~2810 rpm, 43 flatpak, 1 AppImage. Discover set to Flatpak by default, loaded very slowly. Steam was installed via dnf/RPM (flatpak Steam needs manual access to external drives and isn't officially supported; Steam files ~92 GB under ~/.local). VS Code was an RPM from Microsoft's repo. Had swapped to non-free ffmpeg.
- Fedora-era taskbar: Dolphin (not a fan), System Settings, System Monitor, Konsole, Discover, Firefox, Thunderbird, Obsidian, Rufin, Discord, Steam, VS Code, Filezilla, LibreOffice Writer and Calc (barely used), Premiere Pro, Photoshop, Audacity, OBS Studio, GIMP.
- Used to plan an eventual switch to Debian; went to Ubuntu instead.
- Old Anycubic Slicer Next custom flatpak (`com.anycubic.AnycubicSlicer`, from https://github.com/VolIoTinc/anycubicslicernext-flatpak, remote `anycubicslicer-origin`). No longer needed: the printer works in OrcaSlicer now.
