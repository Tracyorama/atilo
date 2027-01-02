> **Note:** This repo is a fork of YadominJinta/atilo. The original has not been maintained since 2021. I am rebuilding my copy for my own Termux setup, and for anyone who wants an easy way to install these distros. The distros have been updated, and some are replaced. All fifteen are tested on aarch64 in Termux.

> **Updated distros**
>
> Alpine, Artix, Gentoo, Debian, Devuan, Ubuntu, Void, openSUSE, Slackware, Chimera, Adélie, Manjaro, AlmaLinux, OpenMandriva and BredOS are updated so far. Devuan, Manjaro, AlmaLinux, OpenMandriva and BredOS are tested on aarch64 in Termux. See [NOTES.md](NOTES.md) for test notes on each distro. The Chinese copy has the same updates.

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

## Distro support chart for CPU architectures

| Distribution  | aarch64 |  arm  | x86_64 | i686  |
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

Adélie is still beta (1.0-beta6, Dec 2024). It was tested on aarch64 in Termux on Dec 31, 2026 with pull, run, apk update and apk add nano.

**Note:** Debian, Ubuntu, openSUSE, Manjaro, AlmaLinux, OpenMandriva and BredOS use systemd. It does not start in Termux or in Atilo, so service commands like systemctl will not work here.

## Artix

Artix uses OpenRC for services.

## Gentoo

Gentoo uses OpenRC here.

## Devuan

Devuan is Debian without systemd. It uses apt for packages, and it has no systemd, so service commands like systemctl do not work here.

``` bash
atilo pull devuan
atilo run devuan
```

The arm64 Devuan image is a third-party build (PocketLinux base rootfs, made from Devuan packages). Devuan's own Docker images are amd64 only.

Tested on aarch64 in Termux: pull and run reached the root prompt in Devuan GNU/Linux 6 (excalibur), `apt update` worked, and `apt install hello` followed by `hello` printed Hello, world!.

## Manjaro

Manjaro ARM uses systemd, so service commands like systemctl do not work here. It uses pacman for packages.

``` bash
atilo pull manjaro
atilo run manjaro
```

The first time you use Manjaro, set up the pacman keyring. The Manjaro ARM rootfs ships without the keyring set up, so this is needed once after install. Run these commands inside Manjaro, at the root prompt:

``` bash
pacman-key --init
pacman-key --populate archlinuxarm manjaro-arm manjaro
```

Then `pacman -Syu` and install packages as normal.

The arm64 image is a Manjaro ARM build from the Manjaro ARM project.

Tested on aarch64 in Termux: pull and run reached the root prompt. Run by hand inside Manjaro, the two keyring commands worked, `pacman -Syu` synced, and `pacman -S tree` installed tree v2.1.0.

## AlmaLinux

AlmaLinux uses systemd, so service commands like systemctl do not work here. The minimal image uses microdnf for packages. It has no dnf or yum.

``` bash
atilo pull almalinux
atilo run almalinux
```

Install packages with microdnf, for example:

``` bash
microdnf install -y tree
```

The first package command downloads the repo metadata, so it takes longer.

Tested on aarch64 in Termux: pull and run reached the root prompt in AlmaLinux 10.3 (Mauve Lion), `microdnf install -y tree` installed tree, and `tree --version` printed tree v2.1.0.

## OpenMandriva

OpenMandriva uses systemd, so service commands like systemctl do not work here. It uses dnf for packages.

``` bash
atilo pull openmandriva
atilo run openmandriva
```

Install packages with dnf, for example:

``` bash
dnf install -y tree
```

The image is OpenMandriva ROME Rolling 25.06 from the official openmandriva/minimal Docker image. OpenMandriva only offers an aarch64 server image. There is no aarch64 desktop ISO.

Tested on aarch64 in Termux: pull and run reached the root prompt (bash-5.2#), `dnf install -y tree` installed tree, and `tree --version` printed tree v2.3.2.

## BredOS

BredOS uses systemd, so service commands like systemctl do not work here. It is Arch-based and built for ARM. It uses pacman for packages.

``` bash
atilo pull bredos
atilo run bredos
```

The first time you use BredOS, set up the pacman keyring. This is manual, like Manjaro. The BredOS rootfs ships without the keyring set up, so this is needed once after a fresh pull. Run these commands inside BredOS, at the root prompt:

``` bash
pacman-key --init
pacman-key --populate bredos
```

Then `pacman -Sy` and install packages as normal.

The image is BredOS Rolling (2026-01-20) from the official bredos/bredos arm64 Docker image on Docker Hub. The image has two layers. Atilo uses the first layer only. The second layer only adds the user bred and a locale.

Tested on aarch64 in Termux: pull and run reached the root prompt. Run by hand inside BredOS, the two keyring commands worked, `pacman -Sy` synced, and tree installed. `tree --version` printed tree v2.1.0.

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
