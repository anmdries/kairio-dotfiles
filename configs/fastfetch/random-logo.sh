#!/bin/bash

LOGOS="$HOME/.config/fastfetch/logos"

IMG=$(find "$LOGOS" -type f \( -name "*.jpg" -o -name "*.png" \) | shuf -n 1)

fastfetch --logo "$IMG"
