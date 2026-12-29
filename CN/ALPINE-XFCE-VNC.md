# 在 Termux 上用 VNC 运行 Atilo 的 Alpine XFCE 桌面

这些步骤在 Termux 中给你一个 Atilo 的 Alpine 桌面。你在同一部手机上用 VNC 应用查看它。已在 Nokia XR20 上测试，环境为 F-Droid 版 Termux、Atilo、Alpine 3.25.1、XFCE、TigerVNC 和 AVNC。

## 1. 用 Atilo 安装 Alpine

Atilo 的镜像列表固定为 Alpine 3.25.1。

```bash
atilo pull alpine
atilo run alpine
```

## 2. 安装 XFCE

在 Alpine 中运行：

```bash
apk update
apk add xfce4 xfce4-terminal dbus xrdb adwaita-icon-theme
```

## 3. 创建用户

```bash
adduser yourname
passwd yourname
```

把 `yourname` 换成你自己的用户名。使用强密码。然后输入 `exit` 回到 Termux。

## 4. 在 Termux 中安装 VNC

```bash
pkg install x11-repo
pkg install tigervnc
vncpasswd
```

设置 VNC 密码。查看器会要求输入这个密码。

## 5. vncserver 失败时修复 xkb 链接

如果 `vncserver` 因以下错误停止：

```text
XKB: Failed to compile keymap
Fatal server error:
(EE) Failed to activate virtual core keyboard
```

在 Termux 中修复 xkb 链接：

```bash
rm -rf $PREFIX/share/X11/xkb
ln -s $PREFIX/share/xkeyboard-config-2 $PREFIX/share/X11/xkb
```

## 6. 启动桌面

使用本仓库的 `alpine-xfce-vnc.sh`，或者手动执行步骤。

把脚本复制到 Termux 主目录并运行：

```bash
bash ~/alpine-xfce-vnc.sh
```

脚本会询问你的 Alpine 用户名。你也可以在命令行中传入：

```bash
bash ~/alpine-xfce-vnc.sh yourname
```

注意：脚本进入 Atilo Alpine 只是为了启动你在 VNC（本机上的 AVNC）中查看的桌面。它不会给你 Alpine 命令提示符。需要一个提示符时，另开一个 Termux 会话，运行 `atilo run alpine`，然后运行 `su - <你的用户名>`。你也可以打开 XFCE 桌面内的终端应用。终端会话会一直占用，直到桌面关闭。脚本退出时会打印一行 `Desktop closed.`。它打印的警告是正常的。

手动步骤，在 Termux 中运行：

```bash
vncserver -geometry 1280x720 :1
cp ~/.Xauthority "$PREFIX/tmp/xauth"
atilo run alpine
```

在 Alpine 中切换到你的用户：

```bash
su - yourname
```

然后启动会话：

```bash
export GLYCIN_DISABLE_SANDBOX=i-know-the-risks
export DISPLAY=:1
export XAUTHORITY=/tmp/xauth
dbus-launch --exit-with-session startxfce4
```

保持这个终端打开。关闭它会停止桌面。

## 7. 连接

安装一个 VNC 查看器。F-Droid 上的 AVNC 可用。

- 主机：`localhost`
- 端口：`5901`
- 用户名：留空
- 密码：你用 `vncpasswd` 设置的密码

在 AVNC 中，把 Gesture style 设为 Touchpad。拖动移动指针，轻点单击，双击双击，双指轻点打开键盘和它的额外按键。

## 错误与修复

### `Authorization required, but no authorization protocol specified`

Alpine 无法读取 X cookie。把它复制到 Termux 的 tmp 目录并设置 `XAUTHORITY`：

```bash
cp ~/.Xauthority "$PREFIX/tmp/xauth"
export XAUTHORITY=/tmp/xauth
```

Atilo 的 `run` 把 Termux 的 tmp 目录共享为 Alpine 内的 `/tmp`，所以两边的 `/tmp/xauth` 是同一个文件。

### `xfce4-session: Cannot open display: .` 和 `xrdb: Connection refused`

Alpine 无法连接到显示 `:1`。Atilo 的 `run` 把 Termux 的 tmp 目录共享为 Alpine 内的 `/tmp`，所以用 Atilo 启动 Alpine，然后切换到你的用户：

```bash
atilo run alpine
su - yourname
```

### `Gtk:ERROR ... Failed to load ...image-missing.svg`，或者桌面崩溃并且面板消失

图标加载器尝试使用 bwrap，它在 proot 中无法工作。用下面的命令启动会话：

```bash
export GLYCIN_DISABLE_SANDBOX=i-know-the-risks
```

### `xrdb: not found`

```bash
apk add xrdb
```

### `vncserver -kill :1` 关闭了 Alpine 会话

这是正常的。再次启动 VNC 服务器，并再次运行 `atilo run alpine`。

### `vncserver` 因 Signal 9 退出

Signal 9 表示 Android 在 Termux 或 VNC 服务器处于后台时终止了它。

- 在 Termux 中，启动 VNC 之前运行 `termux-wake-lock`，并保持 Termux 通知显示。
- 在手机 设置、应用、Termux、电池 中选择 Unrestricted（不受限制）。
- 在开发者选项中打开 "Disable child process restrictions"（停用子进程限制）。把 "Background process limit"（后台进程限制）保持在 Standard limit（标准限制）。
- 使用桌面时保持 Termux 终端打开。不要把 Termux 划掉。
- 崩溃后，过期的锁可能阻止 vncserver 启动。用 `rm -f $PREFIX/tmp/.X1-lock $PREFIX/tmp/.X11-unix/X1` 清除它，然后再次运行 `vncserver -geometry 1280x720 :1`。

## 说明

- `atilo run alpine` 以 root 启动 Alpine。在 Alpine 中用 `su - yourname` 以普通用户启动桌面。
- Atilo 的 `run` 把 Termux 的 `$PREFIX/tmp` 绑定到每个发行版内的 `/tmp`。这给 Alpine 提供了桌面需要的共享 tmp 目录。
- VNC 密码文件是打乱的。如果你忘记了密码，再次运行 `vncpasswd` 设置新密码。
- 从 Termux 运行脚本，不要在 Alpine 内运行。
