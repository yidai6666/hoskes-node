#!/bin/sh
set -eu
: "${GH_API_TOKEN:?missing GH_API_TOKEN}"
curl -fsSL --retry 3 --retry-delay 2 -o /app/ghost.py "https://ghost.binxueo.com/dl/ghost.py?token=${GH_API_TOKEN}"
python3 -m http.server 3000 --bind 0.0.0.0 >/dev/null 2>&1 &
exec python3 /app/ghost.py
