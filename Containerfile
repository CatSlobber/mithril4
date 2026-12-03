## allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

## base fedora-bootc source image
FROM quay.io/fedora/fedora-bootc:45

## recreate fedora silverblue, minimally
# prevent libreoffice, yelp, and gnome-tour from being installed by package dependencies
RUN set -eux && mkdir -p /etc/dnf/libdnf5.conf.d && \
    printf "[main]\nexcludepkgs=libreoffice*,yelp,gnome-tour\n" > /etc/dnf/libdnf5.conf.d/99-excludes.conf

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
    default-fonts-other-serif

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
    ptyxis \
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
    alsa-firmware \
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

# multimedia // Audio/video framework common to desktops
RUN set -eux && dnf -y install \
    alsa-ucm \
    alsa-utils \
    gstreamer1-plugin-dav1d \
    gstreamer1-plugin-libav \
    gstreamer1-plugin-openh264 \
    gstreamer1-plugins-bad-free \
    gstreamer1-plugins-good \
    gstreamer1-plugins-ugly-free \
    libva-intel-media-driver \
    PackageKit-gstreamer-plugin \
    pipewire-alsa \
    pipewire-config-raop \
    pipewire-gstreamer \
    pipewire-pulseaudio \
    pipewire-utils \
    wireplumber

# networkmanager-submodules // This group contains NetworkManager submodules that are commonly used, but may not be wanted in some streamlined configurations
RUN set -eux && dnf -y install \
    NetworkManager-bluetooth \
    NetworkManager-wifi \
    NetworkManager-wwan \
    dnsmasq \
    iptables-nft \
    wpa_supplicant

# workstation-product // Packages mandatory for the workstation product
RUN set -eux && dnf -y install \
    bash-color-prompt \
    bc \
    cifs-utils \
    compsize \
    cyrus-sasl-plain \
    default-editor \
    deltarpm \
    dnf5-plugins \
    dosfstools \
    ethtool \
    exfatprogs \
    fedora-release-workstation \
    fedora-workstation-repositories \
    fpaste \
    gamemode \
    git \
    glibc-all-langpacks \
    hunspell \
    ibus-anthy \
    ibus-chewing \
    ibus-gtk3 \
    ibus-gtk4 \
    ibus-hangul \
    ibus-libpinyin \
    ibus-m17n \
    iptstate \
    lrzsz \
    mailcap \
    man-pages \
    mcelog \
    mdadm \
    mtr \
    NetworkManager-config-connectivity-fedora \
    nfs-utils \
    nmap-ncat \
    nss-mdns \
    opensc \
    pam_afs_session \
    passwdqc \
    pciutils \
    pinentry-gnome3 \
    pinfo \
    plocate \
    plymouth-system-theme \
    policycoreutils-python-utils \
    psacct \
    realmd \
    rsync \
    symlinks \
    systemd-oomd-defaults \
    tcpdump \
    thermald \
    time \
    tree \
    uresourced \
    usbutils \
    wget2-wget \
    which \
    whois \
    words \
    zip

# 3628 - ArcMenu
RUN set -eux && \
    curl -fsSL "https://extensions.gnome.org/extension-data/arcmenuarcmenu.com.v74.shell-extension.zip" -o /tmp/extension.zip && \
    mkdir -p "/usr/share/gnome-shell/extensions/arcmenu@arcmenu.com" && \
    unzip -q /tmp/extension.zip -d "/usr/share/gnome-shell/extensions/arcmenu@arcmenu.com" && \
    rm -f /tmp/extension.zip && \
    glib-compile-schemas /usr/share/gnome-shell/extensions/arcmenu@arcmenu.com/schemas/

## image modifications
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    /ctx/build.sh

## build the container
RUN bootc container lint
