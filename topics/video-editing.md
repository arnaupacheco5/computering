# Video editing

- Camera: Sony ZV-1, 4K 29.97 fps XAVC at 60 Mbps. ~200 GB of H.264 footage; refuses to transcode it all to ProRes.
- Wants to be able to edit on Tessar in emergencies.
- Old MacBooks with 4 GB RAM handled 4K timelines fine. The bar is that.

## Editors tried
- **Premiere Pro** (Wine via Neutron Collider): dislikes Premiere. Fast bin scrolling or very large projects froze the whole system on Fedora.
- **DaVinci Resolve**: rejected. Free version has no codecs, paid version still misses some audio codecs, flaky, needs babying, needs Nvidia, and won't hardware-accelerate the important codecs via OpenCL on Linux (so no good on Tessar).
- **Kdenlive** (Flatpak): does almost everything with some extra steps over Premiere, but scrubbing / fast forward / rewind are slow, barely GPU accelerated. Rendering proxies needs the computer left alone or it crashes. Already tried non-free ffmpeg on Fedora; still slow.
- **Amber** (Olive fork): on the radar, seems to run better, waiting for it to improve. AppImage installed via Gear Lever.

## Won't do
- Proxy clips: too lazy to leave it rendering overnight, and keeps adding new clips while editing.
