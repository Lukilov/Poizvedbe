#!/bin/bash
cd "$(dirname "$0")"
PORT=8765
if lsof -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Strežnik že teče, odpiram http://localhost:$PORT"
  open "http://localhost:$PORT"
  exit 0
fi
echo "SQL peskovnik teče na http://localhost:$PORT  (ustavi s Ctrl+C ali zapri to okno)"
(sleep 1; open "http://localhost:$PORT") &
python3 -m http.server $PORT --bind 127.0.0.1
