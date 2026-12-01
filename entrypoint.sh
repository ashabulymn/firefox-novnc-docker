#!/bin/sh
# Set the VNC password at container start from $VNC_PASSWORD.
# Default (same as the article) is "dummypass" — change it in Dokploy
# > service > Environment > VNC_PASSWORD. VNC passwords are max 8 chars.
set -e
PASS="${VNC_PASSWORD:-dummypass}"
# x11vnc only uses the first 8 characters of a VNC password
PASS="$(printf '%s' "$PASS" | cut -c1-8)"
mkdir -p /root/.vnc
x11vnc -storepasswd "$PASS" /root/.vnc/passwd
exec "$@"
