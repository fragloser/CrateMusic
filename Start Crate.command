#!/bin/bash
# Serves Crate at http://127.0.0.1:8000 and opens it in Safari.
cd "$(dirname "$0")"
( sleep 1.5; open -a Safari "http://127.0.0.1:8000/index.html" ) &
echo "Crate is running at http://127.0.0.1:8000/index.html — close this window to stop it."
python3 -m http.server 8000 --bind 127.0.0.1
