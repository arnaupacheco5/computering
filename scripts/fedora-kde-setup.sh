#!/usr/bin/env bash
# Fedora KDE setup - for BOTH Tessar (laptop, Fedora 45 KDE since 2026-12-13) and Navi (desktop,
# expected to move back to Fedora KDE). The two must stay in equilibrium: same script, same apps.
# The flatpak list is shared with ubuntu-setup.sh via scripts/flatpaks.txt.
# Hardware differences are detected, not hardcoded (Nvidia drivers only if an Nvidia GPU is found).
# Run with:  bash scripts/fedora-kde-setup.sh     (as your normal user, NOT with sudo; it asks for sudo itself)
# Safe to re-run: anything already installed/enabled is skipped.
# Last revised: 2026-12-14 (v5: full dnf upgrade first; Nvidia only built for the running = newest kernel)

set -u
NVIDIA_PENDING=0

# Shared flatpak list (checked up front so nothing half-runs without it)
LIST="$(dirname "$(readlink -f "$0")")/flatpaks.txt"
if [ ! -f "$LIST" ]; then
  echo "!! $LIST not found - run this from the repo (scripts/ folder), not a lone copy."
  exit 1
fi

echo "=== 0/7  Full system update first ==="
# A fresh install is behind; installing on top of half-updated packages broke Navi on 2026-12-14
# (zstd tool vs library mismatch -> dracut couldn't build the new kernel's initramfs).
sudo dnf upgrade --refresh -y

echo "=== 1/7  dnf packages ==="
# flatpak + KDE Connect already ship with Fedora KDE; listed so a re-run fixes them if missing.
# syncthing: dnf, NOT flatpak (the flatpak can't reach other apps' data, e.g. Minecraft worlds).
# kup-backup = the "Backups" page in System Settings (Fedora doesn't preinstall it, Debian did).
#   bup   = engine for Kup's "versioned backup" mode (keeps history)
#   rsync = engine for Kup's "synchronized folder" mode (plain mirror)
# cifs-utils = lets the system mount Cobblestone's SMB share as a normal folder (needed for Kup -> NAS).
# merkuro = KDE's calendar app (Fedora KDE doesn't ship one; Navi's GNOME has GNOME Calendar).
sudo dnf install -y flatpak kde-connect syncthing kup-backup bup rsync cifs-utils merkuro

echo "=== 2/7  Syncthing (runs in the background for your user) ==="
if systemctl --user is-enabled syncthing.service >/dev/null 2>&1; then
  echo "Syncthing user service already enabled, skipping."
else
  systemctl --user enable --now syncthing.service
fi

echo "=== 3/7  KVM / libvirt / virt-manager ==="
# virt-manager from dnf, not flatpak: it must talk to the system libvirt.
# @virtualization = qemu-kvm, libvirt, virt-manager, virt-install, virt-viewer, UEFI firmware.
sudo dnf install -y @virtualization
sudo dnf install -y swtpm swtpm-tools || echo "!! swtpm (TPM for Windows 11 VMs) failed, tell Claude"
# Fedora uses socket-activated libvirt daemons; do NOT enable the old libvirtd.service.
sudo systemctl enable --now virtqemud.socket virtnetworkd.socket virtstoraged.socket 2>/dev/null || true
if getent group libvirt | grep -qw "$USER"; then
  echo "Already in group libvirt, skipping."
else
  sudo usermod -aG libvirt "$USER"
fi
sudo virsh net-autostart default 2>/dev/null || true
sudo virsh net-start default 2>/dev/null || true
echo "--- KVM check - the 'hardware virtualization' line should say PASS"
sudo virt-host-validate qemu || echo "!! If hardware virtualization FAILs: enable it in BIOS/UEFI (Intel VT-x on Tessar, AMD-V/SVM on Navi)"

echo "=== 4/7  Steam (RPM via RPM Fusion nonfree, NOT flatpak) ==="
# Flatpak Steam needs manual access to external drives and isn't officially supported.
if ! rpm -q rpmfusion-free-release rpmfusion-nonfree-release >/dev/null 2>&1; then
  sudo dnf install -y \
    "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
    "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"
else
  echo "RPM Fusion already enabled, skipping."
fi
sudo dnf install -y steam || echo "!! Steam failed to install, tell Claude"

echo "=== 4a/7  Nvidia drivers (RPM Fusion akmod, only if an Nvidia GPU is present, i.e. Navi) ==="
if lspci 2>/dev/null | grep -qi 'vga.*nvidia\|3d.*nvidia'; then
  # Secure Boot: the driver module must be signed with a key the firmware trusts.
  # This makes that key once and queues it for enrollment at the next reboot (asks you for a one-time password).
  if mokutil --sb-state 2>/dev/null | grep -q enabled; then
    sudo dnf install -y akmods kmodtool mokutil openssl
    [ -f /etc/pki/akmods/certs/public_key.der ] || sudo kmodgenca -a
    if ! sudo mokutil --test-key /etc/pki/akmods/certs/public_key.der 2>/dev/null | grep -qi "already"; then  # enrolled or queued
      echo ">>> Pick a one-time password now. On the next reboot a blue 'MOK management' screen appears:"
      echo ">>> Enroll MOK > Continue > Yes > type that password > Reboot."
      sudo mokutil --import /etc/pki/akmods/certs/public_key.der
    fi
  fi
  # The module must be built for the kernel you'll boot. If the update above brought a new kernel,
  # reboot into it first, then re-run this script (it skips everything already done).
  NEWEST="$(rpm -q kernel-core --qf '%{VERSION}-%{RELEASE}.%{ARCH}\n' | sort -V | tail -1)"
  if [ "$(uname -r)" != "$NEWEST" ]; then
    echo "!! Running kernel $(uname -r) but newest installed is $NEWEST."
    echo "!! Skipping Nvidia for now: REBOOT, then run this script again."
    NVIDIA_PENDING=1
  elif modinfo -k "$NEWEST" nvidia >/dev/null 2>&1; then
    echo "Nvidia module already built for $NEWEST, skipping."
  else
    sudo dnf install -y akmod-nvidia xorg-x11-drv-nvidia-cuda "kernel-devel-$NEWEST"
    echo "--- Building the Nvidia module for $NEWEST (a few minutes, don't reboot yet)"
    sudo akmods --force --kernels "$NEWEST" && sudo dracut --force --kver "$NEWEST"
    modinfo -F version -k "$NEWEST" nvidia || echo "!! Nvidia module didn't build - DON'T reboot, tell Claude"
    # Make sure GRUB boots the kernel that has the driver (on Navi it stayed on the old one, 2026-12-14).
    sudo grubby --set-default "/boot/vmlinuz-$NEWEST"
  fi
else
  echo "No Nvidia GPU, skipping."
fi

echo "=== 4b/7  VS Code (Microsoft's RPM repo, NOT flatpak: the flatpak is sandboxed away from your tools) ==="
if [ ! -f /etc/yum.repos.d/vscode.repo ]; then
  sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
  sudo tee /etc/yum.repos.d/vscode.repo >/dev/null <<'REPO'
[code]
name=Visual Studio Code
baseurl=https://packages.microsoft.com/yumrepos/vscode
enabled=1
autorefresh=1
type=rpm-md
gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
REPO
else
  echo "VS Code repo already added, skipping."
fi
sudo dnf install -y code || echo "!! VS Code failed to install, tell Claude"
# Claude Code extension + CLI: still manual, see the runbook.

echo "=== 5/7  Tailscale (official installer) ==="
if ! command -v tailscale >/dev/null 2>&1; then
  curl -fsSL https://tailscale.com/install.sh | sh
else
  echo "Tailscale already installed, skipping."
fi

echo "=== 6/7  Flathub + flatpaks (user scope, same as Navi) ==="
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
mapfile -t FLATPAKS < "$LIST"
# (no KDE-only flatpak extras: KDE Connect and Kup are built in / dnf)

FAILED=()
for line in "${FLATPAKS[@]}"; do
  app="${line%%#*}"; app="${app// /}"        # strip comments/spaces
  [ -z "$app" ] && continue
  if flatpak info --user "$app" >/dev/null 2>&1; then
    echo "--- $app: already installed, skipping"
    continue
  fi
  echo "--- $app: installing"
  if ! flatpak install --user -y --noninteractive flathub "$app"; then
    FAILED+=("$app")
  fi
done

echo "=== 6b/7  Replace Fedora's Firefox RPM with the flatpak (same Firefox as Navi) ==="
# Only remove the RPM once the flatpak is really installed, so you are never browser-less.
if flatpak info --user org.mozilla.firefox >/dev/null 2>&1; then
  if rpm -q firefox >/dev/null 2>&1; then
    sudo dnf remove -y firefox
  else
    echo "Firefox RPM not installed, skipping."
  fi
  xdg-settings set default-web-browser org.mozilla.firefox.desktop 2>/dev/null || true
else
  echo "!! Firefox flatpak is not installed, so the RPM was left alone."
fi

echo "=== 7/7  Taskbar pins (scripts/kde-taskbar.sh) ==="
bash "$(dirname "$(readlink -f "$0")")/kde-taskbar.sh"

echo
echo "================ DONE ================"
if [ "$NVIDIA_PENDING" = 1 ]; then
  echo "!! Nvidia driver NOT installed yet: reboot into the new kernel, then run this script again."
fi
if [ ${#FAILED[@]} -gt 0 ]; then
  echo "These flatpaks FAILED (wrong ID or no network) - tell Claude:"
  printf '  %s\n' "${FAILED[@]}"
fi
cat <<'EOT'

Still manual (see runbooks/reinstall-fedora-kde.md):
 1. Log out and back in (libvirt group, so virt-manager works without a password prompt).
    Navi/Nvidia: REBOOT instead (enroll the MOK key on the blue screen if asked), then check with nvidia-smi.
 2. Tailscale:  sudo tailscale up --qr   (scan from phone)
                sudo tailscale set --operator=$USER
 3. Syncthing: already running. Open Syncthing Tray (or http://127.0.0.1:8384),
    add Cobblestone by device ID (tick Introducer), accept Filestuffs + Obsidian.
 4. KDE Connect: pair with Navi and the phone (System Settings > KDE Connect).
 5. Backups: System Settings > Backups (Kup). Steps in the runbook.
 6. Amber Video Editor: AppImage from https://github.com/baptisterajaut/amber/releases (1.x),
    open with Gear Lever, Unlock > Move to app menu. Copy on Cobblestone (archive/Software/Programs).
 7. Sign back in: Thunderbird, Discord, Rufin/Jellyfin, ZapZap (scan QR), Proton VPN, Steam, Firefox
    (the flatpak Firefox is a NEW profile: sign into Firefox Sync and Proton Pass again).
EOT
