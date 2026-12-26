#!/data/data/com.termux/files/usr/bin/bash
# Start XFCE in Alpine (proot-distro) on the Termux TigerVNC display.
# Run from Termux: bash ~/alpine-xfce-vnc.sh

vncserver -kill :1 >/dev/null 2>&1 || true
sleep 1
vncserver -geometry 1280x720 :1
sleep 1

cp ~/.Xauthority "$PREFIX/tmp/xauth"

proot-distro login alpine --user tracyorama --shared-tmp -- /bin/bash -c 'export GLYCIN_DISABLE_SANDBOX=i-know-the-risks DISPLAY=:1 XAUTHORITY=/tmp/xauth; dbus-launch --exit-with-session startxfce4'
