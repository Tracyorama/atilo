# Update and test notes

Notes for each updated distro. All tests ran on aarch64 in Termux unless stated otherwise.

## Alpine

- Updated to 3.25.1, with the install fixes.
- Tested in Termux.

## Artix

- Replaces Kali.
- Tested on aarch64 in Termux.
- pacman's sandbox is disabled for proot.

## Gentoo

- Replaces Fedora.
- Tested on aarch64 in Termux with pull, run, emerge --sync and emerge app-misc/hello.

## Debian

- Updated from 10 to 13 slim (trixie).
- Tested on aarch64 in Termux with pull, run, apt update and apt install hello.

## Ubuntu

- Updated from 20.04 to 26.04 LTS, using Docker Hub's official Ubuntu image.
- Tested on aarch64 in Termux with pull, run, apt update and apt install hello.

## Void

- Replaces CentOS.
- Uses bash as the root shell, because Void's /bin/sh (dash) does not accept --login.
- Tested on aarch64 in Termux with pull, run, xbps-install hello and hello.

## openSUSE

- Updated to Leap 16.1, using Docker Hub's official image.
- Tested on aarch64 in Termux with pull, run, zypper refresh and zypper install tree.

## Slackware

- Version 15.0+ (Current), aarch64 only, tested on arm64.
- Uses the official Slackware AArch64 miniroot.
- Tested on aarch64 in Termux with pull, run, ping, slackpkg update and slackpkg install.
- Before installing packages, Atilo enables the slackpkg mirror https://slackware.uk/slackwarearm/slackwareaarch64-current/.
- The slackpkg install test installed plasma-nano, because the name nano matches plasma-nano. Nano itself was not installed.

## Adélie

- Version 1.0-beta6 (Dec 2024, still beta), aarch64 only, tested on arm64.
- Uses the official Adélie Linux 1.0-beta6 aarch64 full rootfs.
- Tested on Tracy's Nokia XR20 (aarch64, Termux) on Dec 31, 2026 with pull, run, apk update and apk add nano.
- Adélie is musl based with apk and OpenRC. The package repos are already set in the rootfs.

## Chimera

- Version 20261103, aarch64 only, tested on arm64.
- Uses the official Chimera Linux aarch64 full rootfs.
- The URL file name has the build date 20261103, so it needs an update when Chimera refreshes.
- Tested by hand on aarch64 in Termux with pull, run and apk update.
- The rootfs has no bash by default, and its /bin/sh rejects --login, so Atilo installs bash during config.
