# How to work in this repo

This repo is the source of truth for Arnau's computers: what they are, what's installed, how to set them up again, and every fix that was ever figured out. Old Claude project notes were moved here on 2026-12-13.

## Read first
- `preferences.md` — how Arnau wants help. Follow it.
- `machines/` — one file per device (Navi, Tessar, phones, Cobblestone NAS).
- `topics/apps.md` — the app set both computers should have.
- `runbooks/reinstall-ubuntu.md` (both machines since 2026-12-17) — what to do when Arnau says "I'm reinstalling". Use `scripts/ubuntu-setup.sh`, which reads `scripts/flatpaks.txt`. (`reinstall-fedora-kde.md` / `fedora-kde-setup.sh` are history, Tessar 2026-12-13 to 2026-12-17.)
- `LOG.md` — dated log of what was done and fixed.

## Reaching the machines (SSH)
- User is always `apv`.
- Hostname is the machine's name: `<name>.local` on the LAN, plain `<name>` over Tailscale. E.g. `ssh apv@navi.local`, `ssh apv@tessar`, `ssh apv@cobblestone`.
- sshd: Ubuntu doesn't ship it; `ubuntu-setup.sh` v9 installs it. Tessar: TODO after the 2026-12-17 reinstall (was enabled on Fedora 2026-12-13). Navi and Cobblestone: not recorded yet.

## Rules (short version of preferences.md)
- **KISS.** The easiest, least messy, most reproducible fix wins. No voodoo.
- **GUI first.** Terminal only when it's clearly the easiest route. Arnau knows the terminal, just lazy.
- **Flatpaks first** over distro packages, unless a note says why something isn't a flatpak (Steam, Syncthing, Bazaar, VS Code).
- **One paste-able command** to re-sync: when you need a machine's current state, give ONE command whose whole output they can paste back.
- **Log everything.** Every fix or setup change goes into `LOG.md` (dated) and the relevant machine/topic file, so troubleshooting happens only once. Update the runbook to the *end result*, not the journey.
- **Challenge them** if they did something off-chat and didn't report back: ask what they did and write it down.
- **Tessar and Navi stay in equilibrium**: same OS setup where possible, same app set. Both go (back) to **Ubuntu GNOME** (decided 2026-12-17; the 2026-12-13 Fedora KDE plan is history), so `scripts/ubuntu-setup.sh` must work for both; detect hardware differences (e.g. Nvidia) instead of forking.
- **Same app set.** Any app added/removed on one goes into `topics/apps.md` (and `scripts/flatpaks.txt`) and gets done on the other.
- **Unknown/obscure software:** ask what it is, what it does, where it came from, and a re-download link. If it's important or sketchy, ask them to stash a copy on Cobblestone and note the path.
- Keep history: when something changes, mark the old fact as history instead of silently deleting it.
- Don't invent facts. If something isn't recorded, write "not recorded" or "TODO" and ask.

## Style
Casual tone, swearing and teasing welcome.
