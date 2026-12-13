#!/usr/bin/env bash
# Pin Arnau's apps to the KDE Plasma taskbar, in order. Replaces whatever is pinned now.
# Run in your Plasma session:  bash scripts/kde-taskbar.sh
# Safe to re-run (e.g. after installing VS Code or Premiere): apps that aren't installed yet
# are skipped and listed at the end. The pin list lives here and in topics/taskbar.md.
# Last revised: 2026-12-13 (v1)

set -u

# One line per pin, in taskbar order. Several .desktop names = alternatives, first one found wins.
PINS=(
  "File manager|org.kde.dolphin.desktop"
  "Settings|systemsettings.desktop org.kde.systemsettings.desktop"
  "Terminal|org.kde.konsole.desktop"
  "Discover|org.kde.discover.desktop"
  "Firefox|org.mozilla.firefox.desktop firefox.desktop"
  "Thunderbird|org.mozilla.Thunderbird.desktop org.mozilla.thunderbird.desktop net.thunderbird.Thunderbird.desktop"
  "Calendar|org.kde.merkuro.calendar.desktop"
  "Obsidian|md.obsidian.Obsidian.desktop"
  "Rufin|app.rufin.rufin.desktop"
  "ZapZap|com.rtosta.zapzap.desktop"
  "Discord|com.discordapp.Discord.desktop"
  "Steam|steam.desktop"
  "VS Code|code.desktop com.visualstudio.code.desktop"
  "Audacity|org.audacityteam.Audacity.desktop"
  "Premiere Pro|"          # not installed yet (Neutron Collider); add its .desktop name here once it is
  "GIMP|org.gimp.GIMP.desktop"
  "OBS|com.obsproject.Studio.desktop"
)

# Where .desktop files live (system, flatpak system + user, local)
DIRS=(
  "$HOME/.local/share/applications"
  "$HOME/.local/share/flatpak/exports/share/applications"
  /var/lib/flatpak/exports/share/applications
  /usr/local/share/applications
  /usr/share/applications
)

LAUNCHERS=()
MISSING=()
for pin in "${PINS[@]}"; do
  name="${pin%%|*}"; candidates="${pin#*|}"
  found=""
  for d in $candidates; do
    for dir in "${DIRS[@]}"; do
      if [ -f "$dir/$d" ]; then found="$d"; break 2; fi
    done
  done
  if [ -n "$found" ]; then
    LAUNCHERS+=("\"applications:$found\"")
  else
    MISSING+=("$name")
  fi
done

JOINED="$(IFS=,; echo "${LAUNCHERS[*]}")"
SCRIPT="panels().forEach(function(p){p.widgets().forEach(function(w){
  if (w.type == 'org.kde.plasma.icontasks' || w.type == 'org.kde.plasma.taskmanager') {
    w.currentConfigGroup = ['General'];
    w.writeConfig('launchers', [$JOINED]);
    w.reloadConfig();
  }
})});"

# Over SSH there's no session bus variable; point at the logged-in user's bus.
export DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=/run/user/$(id -u)/bus}"
if dbus-send --session --print-reply --dest=org.kde.plasmashell /PlasmaShell \
     org.kde.PlasmaShell.evaluateScript "string:$SCRIPT" >/dev/null; then
  echo "Taskbar pins set (${#LAUNCHERS[@]} apps)."
else
  echo "!! Couldn't talk to Plasma. Are you logged into the desktop? Tell Claude."
fi
if [ ${#MISSING[@]} -gt 0 ]; then
  echo "Not installed yet, skipped (re-run this script after installing them):"
  printf '  %s\n' "${MISSING[@]}"
fi
