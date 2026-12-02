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
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/


EXTENSION_ID=3628 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org/{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 16 - Auto Move Windows
EXTENSION_ID=16 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 3193 - Blur my Shell
EXTENSION_ID=3193 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 517 - Caffeine
EXTENSION_ID=517 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 10070 - ChromaLeon
EXTENSION_ID=10700 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 3210 - Compiz window effect
EXTENSION_ID=3210 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 3843 - Just Perfection
EXTENSION_ID=3843 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

# 10448 - Simple Taskbar
EXTENSION_ID=10448 && \
SHELL_VERSION=$(gnome-shell --version | awk '{print $3}' | cut -d'.' -f1) && \
INFO=$(curl -fsSL "https://gnome.org{EXTENSION_ID}&shell_version=${SHELL_VERSION}") && \
DOWNLOAD_URL=$(echo "$INFO" | jq -r '.download_url') && \
UUID=$(echo "$INFO" | jq -r '.uuid') && \
curl -fsSL "https://extensions.gnome.org${DOWNLOAD_URL}" -o /tmp/extension.zip && \
mkdir -p "/usr/share/gnome-shell/extensions/${UUID}" && \
unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/${UUID}" && \
rm -f /tmp/extension.zip
glib-compile-schemas /usr/share/gnome-shell/extensions/${UUID}/schemas/

## import gnome customizations
glib-compile-schemas /usr/share/glib-2.0/schemas

## add flathub repo
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

systemctl enable podman.socket
