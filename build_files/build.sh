#!/bin/bash

set -ouex pipefail

## copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

## additional packages from fedora repos
dnf install -y \
    jetbrains-mono-fonts \
    libvirt \
    libvirt-client \
    libvirt-nss \
    lato-fonts \
    rsms-inter-fonts \
    texlive-librebaskerville \
    ocean-sound-theme \
    uswds-public-sans-fonts \
    uv \
    virt-manager \
&& dnf clean all

## install bibata cursors
dnf -y copr enable peterwu/rendezvous
dnf -y install bibata-cursor-themes
dnf -y copr disable peterwu/rendezvous

## gnome extensions
# 3628 - ArcMenu
curl -fsSL "https://extensions.gnome.org/extension-data/arcmenuarcmenu.com.v74.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/arcmenu@arcmenu.com" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/arcmenu@arcmenu.com" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/arcmenu@arcmenu.com/schemas/

# 16 - Auto Move Windows
curl -fsSL "https://extensions.gnome.org/extension-data/auto-move-windowsgnome-shell-extensions.gcampax.github.com.v77.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/auto-move-windows@gnome-shell-extensions.gcampax.github.com" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/auto-move-windows@gnome-shell-extensions.gcampax.github.com" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/auto-move-windows@gnome-shell-extensions.gcampax.github.com/schemas/

# 3193 - Blur my Shell
curl -fsSL "https://extensions.gnome.org/extension-data/blur-my-shellaunetx.v74.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/blur-my-shell@aunetx" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/blur-my-shell@aunetx" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/blur-my-shell@aunetx/schemas/

# 517 - Caffeine
curl -fsSL "https://extensions.gnome.org/extension-data/caffeinepatapon.info.v61.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/caffeine@patapon.info" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/caffeine@patapon.info" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/caffeine@patapon.info/schemas/

# 10070 - ChromaLeon
curl -fsSL "https://extensions.gnome.org/extension-data/user-accent-colorsfabito02.v92.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/user-accent-colors@fabito02" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/user-accent-colors@fabito02" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/user-accent-colors@fabito02/schemas/

# 3210 - Compiz window effect
curl -fsSL "https://extensions.gnome.org/extension-data/compiz-windows-effecthermes83.github.com.v33.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/compiz-windows-effect@hermes83.github.com" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/compiz-windows-effect@hermes83.github.com" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/compiz-windows-effect@hermes83.github.com/schemas/

# 3843 - Just Perfection
curl -fsSL "https://extensions.gnome.org/extension-data/just-perfection-desktopjust-perfection.v37.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/just-perfection-desktop@just-perfection" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/just-perfection-desktop@just-perfection" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/just-perfection-desktop@just-perfection/schemas/

# 10448 - Simple Taskbar
curl -fsSL "https://extensions.gnome.org/extension-data/simple-taskbarsultech.v93.shell-extension.zip" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/simple-taskbar@sultech" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/simple-taskbar@sultech" && \
rm -f /tmp/extension.zip && \
glib-compile-schemas /usr/share/gnome-shell/extensions/simple-taskbar@sultech/schemas/

## import gnome customizations
glib-compile-schemas /usr/share/glib-2.0/schemas

## add flathub repo
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

## configures the podman systemd socket to start automatically on boot
systemctl enable podman.socket
