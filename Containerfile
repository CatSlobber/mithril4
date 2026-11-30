## allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

## base fedora-bootc source image
FROM ghcr.io/ublue-os/akmods-nvidia-open:main-45 AS nvidia-akmods
FROM quay.io/fedora/fedora-bootc:45

## recreate fedora silverblue, minimally
# base-graphical // Common packages for any graphical session
RUN set -eux && dnf -y install \
    mesa-dri-drivers \
    mesa-vulkan-drivers \
    plymouth-system-theme

# container-management // Tools for managing Linux containers
RUN set -eux && dnf -y install \
    buildah \
    flatpak 

# core // Smallest possible installation
RUN set -eux && dnf -y install \
    dnf5-plugins \
    dracut-config-rescue \
    firewalld \
    parted \
    plymouth \
    prefixdevname \
    rootfiles \
    sssd-kcm \
    zram-generator-defaults

# fonts // Fonts packages for rendering text on the desktop
RUN set -eux && dnf -y install \
    default-fonts-cjk-mono \
    default-fonts-cjk-sans \
    default-fonts-cjk-serif \
    default-fonts-core-emoji \
    default-fonts-core-math \
    default-fonts-core-mono \
    default-fonts-core-sans \
    default-fonts-core-serif \
    default-fonts-other-mono \
    default-fonts-other-sans \
    default-fonts-other-serif \
    rsms-inter-fonts \
    jetbrains-mono-fonts \
    lato-fonts \
    texlive-librebaskerville \
    google-noto-color-emoji-fonts \
    uswds-public-sans-fonts

# gnome-desktop // GNOME is a highly intuitive and user friendly desktop environment
RUN set -eux && dnf -y install \
    dconf \
    ModemManager \
    NetworkManager-adsl \
    NetworkManager-libreswan-gnome \
    NetworkManager-openconnect-gnome \
    NetworkManager-openvpn-gnome \
    NetworkManager-ppp \
    NetworkManager-ssh-gnome \
    NetworkManager-wwan \
    PackageKit-command-not-found \
    PackageKit-gtk3-module \
    gdm \
    glib-networking \
    glycin-thumbnailer \
    gnome-bluetooth \
    gnome-control-center \
    gnome-disk-utility \
    gnome-epub-thumbnailer \
    gnome-font-viewer \
    gnome-initial-setup \
    gnome-logs \
    gnome-remote-desktop \
    gnome-session-wayland-session \
    gnome-settings-daemon \
    gnome-shell \
    gst-thumbnailers \
    gvfs-afc \
    gvfs-fuse \
    gvfs-goa \
    gvfs-gphoto2 \
    gvfs-mtp \
    gvfs-smb \
    librsvg2 \
    localsearch \
    mesa-dri-drivers \
    mesa-libEGL \
    papers-nautilus \
    snapshot \
    sushi \
    systemd-oomd-defaults \
    tinysparql \
    vte-profile \
    xdg-desktop-portal \
    xdg-desktop-portal-gnome \
    xdg-user-dirs-gtk

# guest-desktop-agents // Agents used when running as a virtualized desktop
RUN set -eux && dnf -y install \
    hyperv-daemons \
    open-vm-tools-desktop \
    qemu-guest-agent \
    spice-vdagent \
    spice-webdavd \
    virtualbox-guest-additions

# hardware-support // This group is a collection of tools for various hardware specific utilities
RUN set -eux && dnf -y install \
    alsa-sof-firmware \
    b43-fwcutter \
    b43-openfwwf \
    intel-lpmd \
    intel-vsc-firmware \
    iwlegacy-firmware \
    iwlwifi-dvm-firmware \
    iwlwifi-mvm-firmware \
    libertas-firmware \
    usb_modeswitch

## image modifications
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=bind,from=nvidia-akmods,source=/rpms,target=/tmp/akmods-rpms \
    /ctx/build.sh

## install ublue-os/akmods xone
COPY --from=ghcr.io/ublue-os/akmods:main-45 /rpms /tmp/akmods-rpms
RUN dnf -y install /tmp/akmods-rpms/ublue-os/ublue-os-akmods-addons*.rpm && \
    dnf -y install /tmp/akmods-rpms/kmods/kmod-xone*.rpm && \
    rm -rf /tmp/akmods-rpms && \
    dnf clean all

## build the container
RUN bootc container lint
