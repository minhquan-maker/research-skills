#!/bin/sh
# Renders the README images at 2x. Needs Google Chrome and a connection for the font.
cd "$(dirname "$0")" || exit 1
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
shot() { "$CHROME" --headless=new --disable-gpu --hide-scrollbars --default-background-color=00000000 --force-device-scale-factor=2 \
  --virtual-time-budget=6000 --window-size="$2" --screenshot="$PWD/../$1.png" "file://$PWD/$1.html" 2>/dev/null; }
shot banner 1200,360
shot pipeline 1064,540
