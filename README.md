# Nocturne Radio — Jazz & Downtempo

A single-file web radio: 10 live public streams (5 jazz, 5 downtempo), no build step, no dependencies.

## Run

Open `index.html` in any browser, or serve it locally:

```bash
cd ~/Projekty/radio-online
python3 -m http.server 8080
# http://localhost:8080
```

## Stations

| # | Jazz | Stream | # | Downtempo | Stream |
|---|------|--------|---|-----------|--------|
| 01 | Sonic Universe — nu jazz & avant-garde | SomaFM 128k MP3 | 01 | The Trip — trip hop & cinematic beats | SomaFM 128k MP3 |
| 02 | Secret Agent — spy jazz & cinematic lounge | SomaFM 128k MP3 | 02 | Groove Salad — ambient downtempo & chilled grooves | SomaFM 128k MP3 |
| 03 | FIP Jazz — Parisian jazz, curated | Radio France 128k MP3 | 03 | Drone Zone — deep atmospheric ambient | SomaFM 128k MP3 |
| 04 | TSF Jazz — the Paris jazz institution | 128k MP3 | 04 | Fluid — instrumental hip-hop & future soul | SomaFM 128k MP3 |
| 05 | Radio Swiss Jazz — standards, swing & smooth | SRG SSR 128k MP3 | 05 | Radio Paradise Mellow Mix — mellow, eclectic, hand-mixed | 192k MP3 |

All streams are plain MP3 over HTTPS, checked live.

## Features

- Click a station card to tune in; clicking the active card toggles play/pause
- Previous / next station, volume slider, mute
- Live "now playing" track titles for the six SomaFM stations (public `somafm.com/songs/<id>.json` API)
- Keyboard: `Space` play/pause, `←` `→` change station, `M` mute
- OS media keys via the Media Session API
- Last station and volume are remembered in `localStorage`
- Responsive: 5 / 3 / 2 / 1 column grid

## Public address

```bash
./public.sh
```

Serves this folder on `127.0.0.1:8099` and opens a Cloudflare quick tunnel (`cloudflared`, no account needed), then prints the public `https://<name>.trycloudflare.com` URL (also saved to `~/.local/share/radio-online/url.txt`).

- The quick-tunnel URL is **ephemeral**: it only answers while this computer is on and the tunnel process runs, and it changes hostname whenever the tunnel restarts (reboot, `public.sh` after a crash).
- For a permanent address, host `index.html` on any static host (GitHub Pages, Cloudflare Pages, Netlify) — it is one file with no build step.

## Notes

- No audio is hosted here; every stream belongs to its broadcaster (SomaFM, Radio France, TSF Jazz, SRG SSR, Radio Paradise).
- Some broadcasters reject non-browser User-Agents (SomaFM returns 403 to `curl` and headless Chrome), so test in a normal browser.
- Streams may be geo-restricted or change URL over time; edit the `STATIONS` array in `index.html` if one goes offline.
