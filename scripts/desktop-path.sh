#!/usr/bin/env sh
# Prints the local Desktop path, creating it if missing.
DESK="$HOME/Desktop"
if [ -d "$DESK" ]; then echo "EXISTS $DESK"; else mkdir -p "$DESK" && echo "CREATED $DESK"; fi
