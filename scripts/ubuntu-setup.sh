#!/usr/bin/env bash
# Ubuntu setup - run on BOTH Tessar (laptop) and Navi (desktop) so they match.
# Run with:  bash ubuntu-setup.sh
# Safe to re-run: anything already installed is skipped.
# Last revised: 2026-12-02 (v7, idempotency-checked: every step checks state before acting)

set -u

echo "=== 1/4  apt packages ==="
sudo apt update
sudo apt install -y flatpak syncthing gnome-tweaks gnome-shell-extension-gsconnect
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

FLATPAKS=(
  # --- utilities ---
  it.mijorus.gearlever                # Gear Lever (AppImages, e.g. Amber)
  com.mattjakeman.ExtensionManager    # Extension Manager
  org.gnome.World.PikaBackup          # Pika Backup (unused for now)
  io.github.martchus.syncthingtray    # Syncthing Tray
  dev.deedles.Trayscale               # Trayscale (Tailscale tray)
  io.github.alainm23.planify          # Planify (tasks)

  # --- apps ---
  com.rtosta.zapzap                   # ZapZap (WhatsApp)
  com.orcaslicer.OrcaSlicer           # OrcaSlicer (replaces Anycubic Slicer Next)
  org.qbittorrent.qBittorrent
  io.github.shiftey.Desktop           # GitHub Desktop
  com.protonvpn.www                   # Proton VPN
  fr.handbrake.ghb                    # HandBrake
  io.github.wartybix.Constrict        # Constrict (video compressor)
  org.mozilla.firefox                 # Firefox (replaces the Ubuntu snap)
  org.mozilla.thunderbird
  md.obsidian.Obsidian
  app.rufin.rufin                     # Rufin (Jellyfin music)
  com.discordapp.Discord
  org.filezillaproject.Filezilla
  org.audacityteam.Audacity
  com.obsproject.Studio
  org.gimp.GIMP
  org.kde.kdenlive
  org.keepassxc.KeePassXC
)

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
