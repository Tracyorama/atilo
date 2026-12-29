# Alpine XFCE desktop on Termux with VNC (Atilo)

These steps give you an Atilo Alpine desktop in Termux. You view it with a VNC app on the same phone. Tested on a Nokia XR20 with Termux from F-Droid, Atilo, Alpine 3.25.1, XFCE, TigerVNC and AVNC.

## 1. Install Alpine with Atilo

Atilo's image list pins Alpine 3.25.1.

```bash
atilo pull alpine
atilo run alpine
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

Note: the script enters Atilo Alpine only to start the desktop you view in VNC (AVNC on this phone). It gives you no Alpine command prompt. For a prompt, open another Termux session and run `atilo run alpine`, then `su - <your user name>`. You can also open the terminal app inside the XFCE desktop. The terminal session stays busy until the desktop closes. The script exits with a `Desktop closed.` line. The warnings it prints are normal.

Manual steps, from Termux:

```bash
vncserver -geometry 1280x720 :1
cp ~/.Xauthority "$PREFIX/tmp/xauth"
atilo run alpine
```

Inside Alpine, switch to your user:

```bash
su - yourname
```

Then start the session:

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

Alpine cannot read the X cookie. Copy it to Termux's tmp folder and set `XAUTHORITY`:

```bash
cp ~/.Xauthority "$PREFIX/tmp/xauth"
export XAUTHORITY=/tmp/xauth
```

Atilo's `run` shares Termux's tmp folder with `/tmp` inside Alpine, so `/tmp/xauth` is the same file on both sides.

### `xfce4-session: Cannot open display: .` and `xrdb: Connection refused`

Alpine cannot reach display `:1`. Atilo's `run` shares Termux's tmp folder with `/tmp` inside Alpine, so start Alpine with Atilo, then switch to your user:

```bash
atilo run alpine
su - yourname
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

That is normal. Start the VNC server again and run `atilo run alpine` again.

### `vncserver` dies with Signal 9

Signal 9 means Android killed Termux or the VNC server while it was in the background.

- In Termux, run `termux-wake-lock` before you start VNC, and leave the Termux notification showing.
- In phone Settings, Apps, Termux, Battery, pick Unrestricted.
- In Developer options, turn on "Disable child process restrictions". Leave "Background process limit" at Standard limit.
- Keep the Termux terminal open while you use the desktop. Do not swipe Termux away.
- After a crash, a stale lock can stop vncserver from starting. Clear it with `rm -f $PREFIX/tmp/.X1-lock $PREFIX/tmp/.X11-unix/X1`, then run `vncserver -geometry 1280x720 :1` again.

## Notes

- `atilo run alpine` starts Alpine as root. Use `su - yourname` inside Alpine to start the desktop as a normal user.
- Atilo's `run` binds Termux's `$PREFIX/tmp` to `/tmp` inside every distro. This gives Alpine the shared tmp folder that the desktop needs.
- The VNC password file is scrambled. If you forget it, run `vncpasswd` again to set a new one.
- Run the script from Termux, not from inside Alpine.
