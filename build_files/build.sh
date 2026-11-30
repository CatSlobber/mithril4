#!/bin/bash

set -ouex pipefail

## copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

## additional packages from fedora repos
dnf install -y \
    rsms-inter-fonts \
    jetbrains-mono-fonts \
    lato-fonts \
    texlive-librebaskerville \
    ocean-sound-theme \
    uswds-public-sans-fonts \
    uv \
&& dnf clean all

## install bibata cursors
dnf -y copr enable peterwu/rendezvous
dnf -y install bibata-cursor-themes
dnf -y copr disable peterwu/rendezvous

## import gnome customizations
glib-compile-schemas /usr/share/glib-2.0/schemas

systemctl enable podman.socket
