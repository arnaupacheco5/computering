#!/usr/bin/env bash
# Ubuntu (GNOME) setup - for BOTH Tessar (laptop) and Navi (desktop). Back in use for both since 2026-12-17.
# Run with:  bash scripts/ubuntu-setup.sh
# Safe to re-run: anything already installed is skipped.
# Last revised: 2026-12-17 (v10: adds the FlatPark remote; v9: installs openssh-server)
# Needs scripts/flatpaks.txt next to it (clone/download the whole scripts/ folder).

set -u

# Shared flatpak list (checked up front so nothing half-runs without it)
LIST="$(dirname "$(readlink -f "$0")")/flatpaks.txt"
if [ ! -f "$LIST" ]; then
  echo "!! $LIST not found - run this from the repo (scripts/ folder), not a lone copy."
  exit 1
fi

echo "=== 1/4  apt packages ==="
sudo apt update
sudo apt install -y flatpak syncthing gnome-tweaks gnome-shell-extension-gsconnect openssh-server
sudo systemctl enable --now ssh 2>/dev/null || true   # so Claude can reach apv@<name>.local
# Syncthing: this one package gives "Start Syncthing" + "Syncthing Web UI".

# Bazaar (the app store) comes from apt, NOT flatpak (flatpak version misbehaves).
# Package name confirmed on Navi: "bazaar" (0.9.4). Separate call, just in case.
sudo apt install -y bazaar || echo "!! apt package 'bazaar' failed - check network/repos"

echo "=== 1b/4  KVM / libvirt / virt-manager ==="
# (virt-manager from apt, not flatpak: it must talk to the system libvirt)
# Core packages (qemu-kvm no longer exists on new Ubuntu; qemu-system-x86 replaces it)
sudo apt install -y qemu-system-x86 libvirt-daemon-system libvirt-clients virt-manager
# Extras in a separate call so one missing name can't break the core install
sudo apt install -y ovmf swtpm cpu-checker || echo "!! an optional KVM extra failed, tell Claude"
sudo systemctl enable --now libvirtd 2>/dev/null || true
# Groups are created by the packages above, so only add if they exist
for grp in libvirt kvm; do
  if getent group "$grp" >/dev/null; then
    if getent group "$grp" | grep -qw "$USER"; then
      echo "Already in group $grp, skipping."
    else
      sudo adduser "$USER" "$grp"
    fi
  fi
done
# Make the default NAT network start automatically
sudo virsh net-autostart default 2>/dev/null || true
sudo virsh net-start default 2>/dev/null || true
echo "--- KVM check - should say: KVM acceleration can be used"
sudo kvm-ok || echo "!! Enable virtualization in BIOS/UEFI - AMD-V or SVM on Navi, Intel VT-x on Tessar"

echo "=== 2/4  Tailscale (official installer) ==="
if ! command -v tailscale >/dev/null 2>&1; then
  curl -fsSL https://tailscale.com/install.sh | sh
else
  echo "Tailscale already installed, skipping."
fi

echo "=== 3/4  Flathub + flatpaks (user scope, like your current setup) ==="
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
# FlatPark: second remote Arnau wants (2026-12-17). No apps from it yet; install with
#   flatpak --user install flatpark <app-id>
flatpak remote-add --user --if-not-exists flatpark https://dl.flatpark.org/flatpark.flatpakrepo \
  || echo "!! FlatPark remote failed - tell Claude"

# The app list is shared with the Fedora script: scripts/flatpaks.txt (keep this file next to it).
# GNOME-only extras are added here.
mapfile -t FLATPAKS < "$LIST"
FLATPAKS+=(com.mattjakeman.ExtensionManager)   # Extension Manager (GNOME only)

FAILED=()
for line in "${FLATPAKS[@]}"; do
  app="${line%%#*}"; app="${app// /}"        # strip comments/spaces
  [ -z "$app" ] && continue
  # flatpak install exits with an error if the app is already installed,
  # so check first to keep re-runs clean (and not report false failures).
  if flatpak info --user "$app" >/dev/null 2>&1; then
    echo "--- $app: already installed, skipping"
    continue
  fi
  echo "--- $app: installing"
  if ! flatpak install --user -y --noninteractive flathub "$app"; then
    FAILED+=("$app")
  fi
done

echo "=== 3b/4  Replace Firefox snap with the flatpak ==="
# Only remove the snap once the flatpak is really installed, so you are never browser-less.
# Plain 'snap remove' (no --purge) keeps an automatic data snapshot for ~31 days as a safety net.
if flatpak info --user org.mozilla.firefox >/dev/null 2>&1; then
  if snap list firefox >/dev/null 2>&1; then
    sudo snap remove firefox
  else
    echo "Firefox snap not installed, skipping."
  fi
  # The Ubuntu 'firefox' deb is just a stub that pulls the snap back in; remove it too.
  if dpkg -s firefox >/dev/null 2>&1; then
    sudo apt remove -y firefox
  fi
  xdg-settings set default-web-browser org.mozilla.firefox.desktop 2>/dev/null || true
else
  echo "!! Firefox flatpak is not installed, so the snap was left alone."
fi

echo "=== 4/4  GNOME extension ==="
# Takes effect after you log out and back in; harmless if it errors now.
gnome-extensions enable gsconnect@andyholmes.github.io 2>/dev/null || true

echo
echo "================ DONE ================"
if [ ${#FAILED[@]} -gt 0 ]; then
  echo "These flatpaks FAILED (wrong ID or no network) - tell Claude:"
  printf '  %s\n' "${FAILED[@]}"
fi
cat <<'EOF'

Still manual (can't be scripted):
 1. Log out and back in (enables GSConnect, finishes flatpak setup, and applies the
    libvirt/kvm group membership so virt-manager works without a password prompt).
 2. Tailscale:  sudo tailscale up --qr   (scan from phone)
                sudo tailscale set --operator=$USER
 3. Syncthing: open "Start Syncthing", then "Syncthing Web UI".
    Add Cobblestone by device ID (tick Introducer), accept Filestuffs + Obsidian.
 4. Amber Video Editor: get the AppImage from https://github.com/baptisterajaut/amber/releases
    (prefer a 1.x release; 2.0 is pre-alpha), open it with Gear Lever, click Unlock > Move to app menu.
    Keep a copy on Cobblestone (archive/Software/Programs).
 5. Sign back in: Thunderbird, Discord, Rufin/Jellyfin, ZapZap (scan QR), Firefox
    (the flatpak Firefox is a NEW profile: sign into Firefox Sync and Proton Pass again).
EOF
