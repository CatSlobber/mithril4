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
