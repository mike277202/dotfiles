#!/bin/bash
CACHE="/tmp/hyprlock-album.png"
DEFAULT="$HOME/.config/hypr/assets/no-music.png"

# Make sure fallback exists so hyprlock never gets a missing file
[ ! -f "$CACHE" ] && cp "$DEFAULT" "$CACHE"

ART_URL=$(playerctl metadata mpris:artUrl 2>/dev/null)

if [[ -z "$ART_URL" ]]; then
    cp "$DEFAULT" "$CACHE"
elif [[ "$ART_URL" == file://* ]]; then
    cp "${ART_URL#file://}" "$CACHE"
else
    curl -s "$ART_URL" -o "$CACHE"
fi

echo "$CACHE"
