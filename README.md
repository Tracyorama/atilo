> **Note:** This repo is a fork of YadominJinta/atilo. The original has not been maintained since 2021. I am rebuilding my copy for my own Termux setup. The distros have been updated, and some are replaced. All nine are tested on aarch64 in Termux.

> **Updated distros**
>
> Alpine, Artix, Gentoo, Debian, Ubuntu, Void, openSUSE, Slackware and Chimera are updated so far. Alpine is updated to 3.25.1, with the install fixes and tested in Termux. Artix replaces Kali and was tested on aarch64 in Termux, with pacman's sandbox disabled for proot. Gentoo replaces Fedora. Gentoo was tested on aarch64 in Termux with pull, run, emerge --sync and emerge app-misc/hello. Debian is updated from 10 to 13 slim (trixie). Debian was tested on aarch64 in Termux with pull, run, apt update and apt install hello. Ubuntu is updated from 20.04 to 26.04 LTS using Docker Hub's official Ubuntu image. Ubuntu was tested on aarch64 in Termux with pull, run, apt update and apt install hello. Void replaces CentOS. Void uses bash as the root shell, because Void's /bin/sh (dash) does not accept --login. Void was tested on aarch64 in Termux with pull, run, xbps-install hello and hello. openSUSE is updated to Leap 16.1 using Docker Hub's official image. openSUSE was tested on aarch64 in Termux with pull, run, zypper refresh and zypper install tree. Slackware 15.0+ (Current), aarch64 only, tested on arm64. It uses the official Slackware AArch64 miniroot. Slackware was tested on aarch64 in Termux with pull, run, ping, slackpkg update and slackpkg install. Before installing packages, Atilo enables the slackpkg mirror https://slackware.uk/slackwarearm/slackwareaarch64-current/. The slackpkg install test installed plasma-nano, because the name nano matches plasma-nano. Nano itself was not installed. Chimera Linux 20261103, aarch64 only, tested on arm64. It uses the official Chimera Linux aarch64 full rootfs. The URL file name has the build date 20261103, so it needs an update when Chimera refreshes. Chimera was tested by hand on aarch64 in Termux with pull, run and apk update. The rootfs has no bash by default, and its /bin/sh rejects --login, so Atilo installs bash during config. The Chinese copy has the same Alpine, Artix, Gentoo, Debian, Ubuntu, Void, openSUSE, Slackware and Chimera updates.

# Atilo

A program to install linux on termux  

![Test](https://github.com/YadominJinta/atilo/workflows/Test/badge.svg)
  
中文用户[点击这里](https://github.com/Tracyorama/atilo/blob/master/CN/README_CN.md)

## Installation

``` bash
pkg install python python-pip proot curl
pip install requests tqdm prettytable
curl -fsSL https://raw.githubusercontent.com/Tracyorama/atilo/master/atilo -o $PREFIX/bin/atilo
chmod +x $PREFIX/bin/atilo
```

**Note:** If you used the original Atilo before, remove the old script first with `rm $PREFIX/bin/atilo`, then run the install steps above. Distros pulled with the old script may need `atilo remove <distro>` and a fresh pull from this repo, because the old settings are saved.

## Usage

**Note:** Atilo keeps its own copy of each distro in `~/.atilo/`. It does not touch distros you installed with proot-distro.

``` bash
atilo [command] [Arguments]
Atilo           2.0
Usage: atilo [Command] [Argument]

Atilo is a program to help you install some GNU/Linux distributions on Termux.

Commands:
images           list available images
remove           remove installed images
pull             pulling an image
run              run an image
clean            clean tmps
help             show this help.
```

## Note on Gentoo System Maintenance

Keep your package list and search index fresh with a few commands:

- `emaint --sync` updates your package list. Run it at most once a day.
- `eix-update` rebuilds the eix search index. Run it after a sync. This only works if you installed eix first.
- `emerge --sync` does the same job as `emaint --sync`. Use one or the other.

Gentoo asks users not to sync more than once a day. Too many syncs can get you temporarily blocked from the servers.

Be patient. A sync and compiling packages can take a while, especially on a phone.

## Support Linux

| Distribution  | aarch64 |  arm  | x86_64 | i686  |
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

For customization options, [see here](https://github.com/Tracyorama/termux-keyboard-and-display).

One thing worth noting is that Neofetch is no longer available in apk packages, so you might want to replace it with Hyfetch.

![Atilo Alpine XFCE desktop](docs/alpine-desktop.png)

## GUI

Alpine GUI on Termux with VNC: https://tracyorama.github.io/atilo/

## Link in Bio

[My link in Bio](https://llclickpro.com/Bio-Tracyorama/) · [Made with FreeBuff](https://freebuff.com/?ref=ref-1340a096-294b-403e-978a-1e81b0ed0ea7&via=rewards_link)

## My Other Projects

1. [Tracyorama.github.io](https://github.com/Tracyorama/Tracyorama.github.io) - source for my terminal-style personal site at https://tracyorama.github.io
2. [Tracyorama](https://github.com/Tracyorama/Tracyorama) - my GitHub profile README
3. [termux-keyboard-and-display](https://github.com/Tracyorama/termux-keyboard-and-display) - Termux keyboard and display guide
4. [gentoo-on-termux](https://github.com/Tracyorama/gentoo-on-termux) - Gentoo on Termux guide
5. [discordian-date-termux](https://github.com/Tracyorama/discordian-date-termux) - Discordian date tool for Termux
6. [thelematime-termux](https://github.com/Tracyorama/thelematime-termux) - Thelema time tool for Termux
7. [thelematime](https://github.com/Tracyorama/thelematime) - Thelema time tool
