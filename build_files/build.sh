#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# Additional packages from Fedora repos
dnf install -y \
    rsms-inter-fonts \
    jetbrains-mono-fonts \
    lato-fonts \
    texlive-librebaskerville \
    ocean-sound-theme \
    uswds-public-sans-fonts \
    uv \
&& dnf clean all

# Install bibata cursors
dnf -y copr enable peterwu/rendezvous
dnf -y install bibata-cursor-themes
dnf -y copr disable peterwu/rendezvous

systemctl enable podman.socket
