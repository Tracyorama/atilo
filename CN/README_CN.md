> **注意：** 本仓库是 YadominJinta/atilo 的副本。原仓库自 2021 年起不再维护。我正在为自己的 Termux 环境重建这个副本，也为任何想轻松安装这些发行版的人。发行版已更新，其中一些已替换。十五个发行版都已在 Termux 的 aarch64 上测试。

> **已更新的发行版**
>
> 目前 Alpine、Artix、Gentoo、Debian、Devuan、Ubuntu、Void、openSUSE、Slackware、Chimera、Adélie、Manjaro、AlmaLinux、OpenMandriva 和 BredOS 已更新。Devuan、Manjaro、AlmaLinux、OpenMandriva 和 BredOS 已在 Termux 的 aarch64 上测试。每个发行版的测试记录见 [NOTES.md](../NOTES.md)。中文版也有相同的更新。

# Atilo

在Termux安装Linux

![Test](https://github.com/YadominJinta/atilo/workflows/Test/badge.svg)

## 安装

``` bash
pkg install python python-pip proot curl
pip install requests tqdm prettytable beautifulsoup4
curl -fsSL https://raw.githubusercontent.com/Tracyorama/atilo/master/CN/atilo_cn -o $PREFIX/bin/atilo
chmod +x $PREFIX/bin/atilo
```

**注意：** 如果你以前用过原版 Atilo，请先用 `rm $PREFIX/bin/atilo` 删除旧脚本，然后运行上面的安装步骤。用旧脚本拉取的发行版可能需要运行 `atilo remove <发行版>` 并从此仓库重新拉取，因为旧设置已被保存。

## 使用方法

**注意：** Atilo 会把每个发行版的副本保存在自己的 `~/.atilo/` 目录中。它不会改动你用 proot-distro 安装的发行版。

``` bash
Atilo           2.0
Usage: atilo [命令] [参数]

Atilo 是一个用来帮助你在termux上安装不同的GNU/Linux发行版的程序

命令:
images           列出可用镜像
remove           移除本地的镜像
pull             拉取远的镜像
run              运行镜像
clean            清除缓存
help             帮助
```

## 关于 Gentoo 系统维护的说明

用下面几个命令保持软件包列表和搜索索引为最新：

- `emaint --sync` 更新软件包列表。每天最多运行一次。
- `eix-update` 重建 eix 搜索索引。同步之后再运行它。只有先安装 eix 后才能使用它。
- `emerge --sync` 和 `emaint --sync` 作用相同。二选一即可。

Gentoo 要求用户每天同步不要超过一次。同步过于频繁可能会被服务器暂时封禁。

请耐心等待。同步和编译软件包都可能需要一段时间，在手机上尤其如此。

## 各发行版支持的 CPU 架构图表

| 发行版        | aarch64 |  arm  | x86_64 | i686  |
| ------------- | :-----: | :---: | :----: | :---: |
| Adélie        |    √    |   ×   |   ×    |   ×   |
| AlmaLinux     |    √    |   ×   |   ×    |   ×   |
| Alpine        |    √    |   √   |   √    |   √   |
| Artix         |    √    |   ×   |   √    |   ×   |
| bredos        |    √    |   ×   |   ×    |   ×   |
| Chimera       |    √    |   ×   |   ×    |   ×   |
| Debian        |    √    |   √   |   √    |   √   |
| Devuan        |    √    |   ×   |   ×    |   ×   |
| Gentoo        |    √    |   √   |   √    |   √   |
| Manjaro       |    √    |   ×   |   ×    |   ×   |
| OpenMandriva  |    √    |   ×   |   ×    |   ×   |
| openSUSE      |    √    |   ×   |   √    |   ×   |
| Slackware     |    √    |   ×   |   ×    |   ×   |
| Ubuntu        |    √    |   √   |   √    |   ×   |
| Void          |    √    |   √   |   √    |   √   |

Adélie 仍处于测试阶段（1.0-beta6，2024 年 12 月）。2026 年 12 月 31 日在 Termux 的 aarch64 上测试了 pull、run、apk update 和 apk add nano。

**注意：** Debian、Ubuntu、openSUSE、Manjaro、AlmaLinux、OpenMandriva 和 BredOS 使用 systemd。它不会在 Termux 或 Atilo 中启动，因此 systemctl 这类服务命令在这里无法使用。

## Artix

Artix 使用 OpenRC 管理服务。

## Gentoo

这里的 Gentoo 使用 OpenRC。

## Devuan

Devuan 是没有 systemd 的 Debian。它使用 apt 管理软件包，并且没有 systemd，因此 systemctl 这类服务命令在这里无法使用。

``` bash
atilo pull devuan
atilo run devuan
```

arm64 的 Devuan 镜像由第三方构建（PocketLinux 基础 rootfs，由 Devuan 软件包制作），因为 Devuan 自己的 Docker 镜像只有 amd64。

已在 Termux 的 aarch64 上测试：pull 和 run 进入 Devuan GNU/Linux 6（excalibur）的 root 提示符，`apt update` 正常，`apt install hello` 后运行 `hello` 输出 Hello, world!。

## Manjaro

Manjaro ARM 使用 systemd，因此 systemctl 这类服务命令在这里无法使用。它使用 pacman 管理软件包。

``` bash
atilo pull manjaro
atilo run manjaro
```

第一次使用 Manjaro 时，需要设置 pacman 密钥环。Manjaro ARM 的 rootfs 没有预置密钥环，因此安装后需要运行一次。请在 Manjaro 中的 root 提示符下运行这些命令：

``` bash
pacman-key --init
pacman-key --populate archlinuxarm manjaro-arm manjaro
```

之后就可以像平常一样运行 `pacman -Syu` 并安装软件包。

arm64 的镜像由 Manjaro ARM 项目构建（Manjaro ARM）。

已在 Termux 的 aarch64 上测试：pull 和 run 进入 root 提示符。在 Manjaro 中手动运行这两个密钥环命令成功，`pacman -Syu` 同步成功，`pacman -S tree` 安装了 tree v2.1.0。

## AlmaLinux

AlmaLinux 使用 systemd，因此 systemctl 这类服务命令在这里无法使用。这个最小镜像使用 microdnf 管理软件包，没有 dnf 或 yum。

``` bash
atilo pull almalinux
atilo run almalinux
```

用 microdnf 安装软件包，例如：

``` bash
microdnf install -y tree
```

第一次运行软件包命令会下载软件仓库的元数据，因此需要更长时间。

已在 Termux 的 aarch64 上测试：pull 和 run 进入 AlmaLinux 10.3（Mauve Lion）的 root 提示符，`microdnf install -y tree` 安装了 tree，`tree --version` 输出 tree v2.1.0。

## OpenMandriva

OpenMandriva 使用 systemd，因此 systemctl 这类服务命令在这里无法使用。它使用 dnf 管理软件包。

``` bash
atilo pull openmandriva
atilo run openmandriva
```

用 dnf 安装软件包，例如：

``` bash
dnf install -y tree
```

该镜像是 OpenMandriva ROME Rolling 25.06，来自官方的 openmandriva/minimal Docker 镜像。OpenMandriva 只提供 aarch64 服务器镜像，没有 aarch64 桌面 ISO。

已在 Termux 的 aarch64 上测试：pull 和 run 进入 root 提示符（bash-5.2#），`dnf install -y tree` 安装了 tree，`tree --version` 输出 tree v2.3.2。

## BredOS

BredOS 使用 systemd，因此 systemctl 这类服务命令在这里无法使用。它基于 Arch，为 ARM 构建，使用 pacman 管理软件包。

``` bash
atilo pull bredos
atilo run bredos
```

第一次使用 BredOS 时，需要手动设置 pacman 密钥环，和 Manjaro 一样。BredOS 的 rootfs 没有预置密钥环，因此重新拉取后需要运行一次。请在 BredOS 中的 root 提示符下运行这些命令：

``` bash
pacman-key --init
pacman-key --populate bredos
```

之后就可以运行 `pacman -Sy` 并正常安装软件包。

该镜像是 BredOS Rolling（2026-01-20），来自 Docker Hub 上官方的 bredos/bredos arm64 Docker 镜像。这个镜像有两层。Atilo 只使用第一层。第二层只添加用户 bred 和一个 locale。

已在 Termux 的 aarch64 上测试：pull 和 run 进入 root 提示符。在 BredOS 中手动运行这两个密钥环命令成功，`pacman -Sy` 同步成功，tree 安装成功，`tree --version` 输出 tree v2.1.0。

## Alpine

自定义选项见[这里](https://github.com/Tracyorama/termux-keyboard-and-display)。

另请注意，apk 软件包中已没有 Neofetch，你可以考虑改用 Hyfetch。

![Atilo Alpine XFCE 桌面](../docs/alpine-desktop.png)

## 图形

在 Termux 上用 VNC 运行 Alpine 图形界面（使用 Atilo）：https://tracyorama.github.io/atilo/

中文步骤见 [CN/ALPINE-XFCE-VNC.md](ALPINE-XFCE-VNC.md)。

## 个人链接

[我的个人链接](https://llclickpro.com/Bio-Tracyorama/) · [Made with FreeBuff](https://freebuff.com/?ref=ref-1340a096-294b-403e-978a-1e81b0ed0ea7&via=rewards_link)

## 我的其他项目

1. [Tracyorama.github.io](https://github.com/Tracyorama/Tracyorama.github.io) - 我的终端风格个人网站 https://tracyorama.github.io 的源码
2. [Tracyorama](https://github.com/Tracyorama/Tracyorama) - 我的 GitHub 个人主页 README
3. [termux-keyboard-and-display](https://github.com/Tracyorama/termux-keyboard-and-display) - Termux 键盘和显示指南
4. [gentoo-on-termux](https://github.com/Tracyorama/gentoo-on-termux) - Gentoo on Termux 指南
5. [discordian-date-termux](https://github.com/Tracyorama/discordian-date-termux) - Termux 的 Discordian 日期工具
6. [thelematime-termux](https://github.com/Tracyorama/thelematime-termux) - Termux 的 Thelema 时间工具
7. [thelematime](https://github.com/Tracyorama/thelematime) - Thelema 时间工具
