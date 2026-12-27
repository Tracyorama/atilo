#!/data/data/com.termux/files/usr/bin/bash
# Start XFCE in Alpine (proot-distro) on the Termux TigerVNC display.
# Usage: bash alpine-xfce-vnc.sh [alpine-username]
# Run from Termux. If no user name is given, the script asks for it.

ALPINE_USER="${1:-}"
if [ -z "$ALPINE_USER" ]; then
  read -r -p "Alpine user name: " ALPINE_USER
fi

vncserver -kill :1 >/dev/null 2>&1 || true
sleep 1
vncserver -geometry 1280x720 :1
sleep 1

cp ~/.Xauthority "$PREFIX/tmp/xauth"

proot-distro login alpine --user "$ALPINE_USER" --shared-tmp -- /bin/bash -c 'export GLYCIN_DISABLE_SANDBOX=i-know-the-risks DISPLAY=:1 XAUTHORITY=/tmp/xauth; dbus-launch --exit-with-session startxfce4'
