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
    ocean-sound-theme \
    uswds-public-sans-fonts \
    uv \
    virt-manager \
&& dnf clean all

## install bibata cursors
dnf -y copr enable peterwu/rendezvous
dnf -y install bibata-cursor-themes
dnf -y copr disable peterwu/rendezvous

## import gnome customizations
glib-compile-schemas /usr/share/glib-2.0/schemas

## add flathub repo (change to manually download and place the file)
## fedora flatpak repo is still present and enabled by default (change that)
#flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
curl https://negativo17.org/repos/fedora-multimedia.repo /etc/yum.repos.d/negativo17-fedora-multimedia.repo

## configures the podman systemd socket to start automatically on boot
systemctl enable podman.socket
