#!/usr/bin/env bash
# Publish Nocturne Radio on a public https URL via a Cloudflare quick tunnel.
# Usage: ./public.sh        (prints the current public URL, starting things if needed)
# Needs ~/.local/bin/cloudflared (cloudflared-linux-amd64 from GitHub releases).
# The URL lives as long as this computer and the tunnel process stay up; a restart
# gives a new hostname.
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
STATE="$HOME/.local/share/radio-online"
PORT=8099
LOG="$STATE/tunnel.log"
CF="${CLOUDFLARED:-$HOME/.local/bin/cloudflared}"

mkdir -p "$STATE"

# 1) local static server (loopback only; the tunnel is the public door)
if ! curl -fsS -m 3 -o /dev/null "http://127.0.0.1:$PORT/index.html" 2>/dev/null; then
  nohup python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$DIR" >/dev/null 2>&1 &
  sleep 1
fi

# 2) cloudflared quick tunnel
if ! pgrep -f "cloudflared tunnel --no-autoupdate --url http://127.0.0.1:$PORT" >/dev/null 2>&1; then
  rm -f "$LOG"
  nohup "$CF" tunnel --no-autoupdate --url "http://127.0.0.1:$PORT" --logfile "$LOG" >/dev/null 2>&1 &
fi

# 3) wait for the assigned hostname
URL=""
for _ in $(seq 1 30); do
  URL=$(grep -oE "https://[a-zA-Z0-9.-]+\.trycloudflare\.com" "$LOG" 2>/dev/null | head -1 || true)
  [ -n "$URL" ] && break
  sleep 1
done
if [ -z "$URL" ]; then
  echo "Tunnel did not come up — see $LOG" >&2
  exit 1
fi
printf '%s\n' "$URL" > "$STATE/url.txt"
echo "$URL"
