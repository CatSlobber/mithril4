[![mithril4 build badge](https://github.com/catslobber/mithril4/actions/workflows/build.yml/badge.svg)](https://github.com/catslobber/mithril4/actions/workflows/build.yml)

To Do:

fix these services:
  systemd-remount-fs.service
  tuned-ppd.service

fix:
mithril@fedora:~$ asdf
bash: asdf: command not found...
Failed to search for file: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.freedesktop.PackageKit': unit failed

fix: flathub repo not present after install

Flatpaks (preinstall vs bake into the image)
- include dependencies? (free desktop / qt6)

System + flatpak update services

akmods + dependencies
- ublue/packages
- ublue/signing
- ublue/akmods
- Secure boot
- nvidia
- xone

Bootloader
- replace grub with systemd-boot
- plymouth theme ?
- UKI

GNOME Extensions
- better download and install script
- update extension gschemas
- include MediaShell
