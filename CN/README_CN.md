> **注意：** 本仓库是 YadominJinta/atilo 的副本。原仓库自 2021 年起不再维护。我正在为自己的 Termux 环境重建这个副本。发行版已更新，其中一些已替换。九个发行版都已在 Termux 的 aarch64 上测试。

> **已更新的发行版**
>
> 目前 Alpine、Artix、Gentoo、Debian、Ubuntu、Void、openSUSE、Slackware 和 Chimera 已更新。Alpine 已更新到 3.25.1，带有安装修复，并在 Termux 中测试过。Artix 取代了 Kali，已在 Termux 的 aarch64 上测试，并为 proot 关闭了 pacman 的沙盒。Gentoo 取代了 Fedora。Gentoo 已在 Termux 的 aarch64 上测试，包括 pull、run、emerge --sync 和 emerge app-misc/hello。Debian 已从 10 更新到 13 slim（trixie）。Debian 已在 Termux 的 aarch64 上测试，包括 pull、run、apt update 和 apt install hello。Ubuntu 已从 20.04 更新到 26.04 LTS，使用 Docker Hub 的官方 Ubuntu 镜像。Ubuntu 已在 Termux 的 aarch64 上测试，包括 pull、run、apt update 和 apt install hello。Void 取代了 CentOS。Void 使用 bash 作为 root 的 shell，因为 Void 的 /bin/sh（dash）不接受 --login。Void 已在 Termux 的 aarch64 上测试，包括 pull、run、xbps-install hello 和 hello。openSUSE 已更新到 Leap 16.1，使用 Docker Hub 的官方镜像。openSUSE 已在 Termux 的 aarch64 上测试，包括 pull、run、zypper refresh 和 zypper install tree。Slackware 15.0+ (Current)，仅支持 aarch64，已在 arm64 上测试。它使用官方的 Slackware AArch64 miniroot。Slackware 已在 Termux 的 aarch64 上测试，包括 pull、run、ping、slackpkg update 和 slackpkg install。安装软件包前，Atilo 会启用 slackpkg 镜像 https://slackware.uk/slackwarearm/slackwareaarch64-current/。slackpkg install 测试安装的是 plasma-nano，因为名称 nano 匹配到了 plasma-nano。Nano 本身没有安装。 Chimera Linux 20261103，仅支持 aarch64，已在 arm64 上测试。它使用官方的 Chimera Linux aarch64 完整 rootfs。URL 文件名带有构建日期 20261103，所以 Chimera 更新时需要更新这个地址。Chimera 已在 Termux 的 aarch64 上手动测试，包括 pull、run 和 apk update。rootfs 默认没有 bash，且它的 /bin/sh 不接受 --login，所以 Atilo 会在配置时安装 bash。中文版也有相同的 Alpine、Artix、Gentoo、Debian、Ubuntu、Void、openSUSE、Slackware 和 Chimera 更新。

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

## 支持的发行版

| 发行版        | aarch64 |  arm  | x86_64 | i686  |
| ------------- | :-----: | :---: | :----: | :---: |
| Alpine        |    √    |   √   |   √    |   √   |
| Void          |    √    |   √   |   √    |   √   |
| Debian        |    √    |   √   |   √    |   √   |
| Gentoo        |    √    |   √   |   √    |   √   |
| Artix         |    √    |   ×   |   √    |   ×   |
| openSUSE      |    √    |   ×   |   √    |   ×   |
| Ubuntu        |    √    |   √   |   √    |   ×   |
| Slackware     |    √    |   ×   |   ×    |   ×   |
| Chimera       |    √    |   ×   |   ×    |   ×   |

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
6. [thelematime-termux](https://github.com/Tracyorama/thelematime-termux) - Thelema 时间工具 for Termux
7. [thelematime](https://github.com/Tracyorama/thelematime) - Thelema 时间工具
