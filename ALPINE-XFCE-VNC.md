# Alpine XFCE desktop on Termux with VNC

These steps give you an Alpine Linux desktop in Termux. You view it with a VNC app on the same phone. Tested on a Nokia XR20 with Termux from F-Droid, proot-distro, Alpine 3.25.1, XFCE, TigerVNC and AVNC.

## 1. Install Alpine

```bash
pkg install proot-distro
proot-distro install alpine:3.25.1
proot-distro login alpine
```

## 2. Install XFCE

Inside Alpine:

```bash
apk update
apk add xfce4 xfce4-terminal dbus xrdb adwaita-icon-theme
```

## 3. Make a user

```bash
adduser yourname
passwd yourname
```

Replace `yourname` with your own user name. Use a strong password. Then type `exit` to go back to Termux.

## 4. Install VNC in Termux

```bash
pkg install x11-repo
pkg install tigervnc
vncpasswd
```

Set a VNC password. This is the password your viewer asks for.

## 5. Fix the xkb link if vncserver fails

If `vncserver` stops with this error:

```text
XKB: Failed to compile keymap
Fatal server error:
(EE) Failed to activate virtual core keyboard
```

Fix the xkb link in Termux:

```bash
rm -rf $PREFIX/share/X11/xkb
ln -s $PREFIX/share/xkeyboard-config-2 $PREFIX/share/X11/xkb
```

## 6. Start the desktop

Use `alpine-xfce-vnc.sh` from this repo, or do the steps by hand.

Copy the script to your Termux home and run it:

```bash
bash ~/alpine-xfce-vnc.sh
```

The script asks for your Alpine user name. You can also pass it on the command line:

```bash
bash ~/alpine-xfce-vnc.sh yourname
```

Manual steps, from Termux:

```bash
vncserver -geometry 1280x720 :1
cp ~/.Xauthority "$PREFIX/tmp/xauth"
proot-distro login alpine --user yourname --shared-tmp
```

Inside Alpine:

```bash
export GLYCIN_DISABLE_SANDBOX=i-know-the-risks
export DISPLAY=:1
export XAUTHORITY=/tmp/xauth
dbus-launch --exit-with-session startxfce4
```

Keep this terminal open. Closing it stops the desktop.

## 7. Connect

Install a VNC viewer. AVNC from F-Droid works.

- Host: `localhost`
- Port: `5901`
- Username: leave empty
- Password: the one you set with `vncpasswd`

In AVNC, set Gesture style to Touchpad. Drag moves the pointer, tap clicks, double tap double-clicks, and a two-finger tap opens the keyboard and its extra keys.

## Errors and fixes

### `Authorization required, but no authorization protocol specified`

Alpine cannot read the X cookie. Copy it to the shared tmp folder and set `XAUTHORITY`:

```bash
cp ~/.Xauthority "$PREFIX/tmp/xauth"
export XAUTHORITY=/tmp/xauth
```

### `xfce4-session: Cannot open display: .` and `xrdb: Connection refused`

Alpine has its own `/tmp`, so it cannot reach display `:1`. Log in with shared tmp:

```bash
proot-distro login alpine --user yourname --shared-tmp
```

### `Gtk:ERROR ... Failed to load ...image-missing.svg`, or the desktop crashes and the panel is missing

The icon loader tries to use bwrap, which does not work inside proot. Start the session with:

```bash
export GLYCIN_DISABLE_SANDBOX=i-know-the-risks
```

### `xrdb: not found`

```bash
apk add xrdb
```

### `vncserver -kill :1` closes the Alpine session

That is normal. Start the VNC server again and log back in to Alpine.

## Notes

- `proot-distro login` runs as root. Use `--user` to start the desktop as a normal user.
- The VNC password file is scrambled. If you forget it, run `vncpasswd` again to set a new one.
- Run the script from Termux, not from inside Alpine.
