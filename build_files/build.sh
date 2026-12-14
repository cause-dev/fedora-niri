#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# Install packages
dnf5 install -y \
    --exclude=gnome-keyring,waybar,swaylock,fuzzel,alacritty \
    fish \
    android-tools \
    bat \
    lsd \
    btop \
    just \
    docker-compose \
    podman-docker \
    libatomic \
    niri \
    noctalia \
    nautilus \
    ptyxis \
    greetd \
    greetd-selinux \
    oo7-portal \
    pam_oo7 \
    oo7-cli \
    gcr \
    brightnessctl \
    playerctl

# Add the Terra repo temporarily, install noctalia-greeter, and clean up
curl -fsSL https://github.com/terrapkg/subatomic-repos/raw/main/terra.repo -o /etc/yum.repos.d/terra.repo
dnf5 install -y noctalia-greeter
rm -f /etc/yum.repos.d/terra.repo


# Install mise
curl -fsSL https://mise.run | MISE_INSTALL_PATH=/usr/bin/mise sh
rm -rf /root/.local/share/mise /root/.local/bin/mise

# Install AdwaitaMono Nerd Font
NERD_FONT_REPO="ryanoasis/nerd-fonts"
FONT_NAME="AdwaitaMono"
mkdir -p "/usr/share/fonts/nerd-fonts/${FONT_NAME}"
curl -fsSL "https://github.com/${NERD_FONT_REPO}/releases/latest/download/${FONT_NAME}.tar.xz" \
  | tar -xJ -C "/usr/share/fonts/nerd-fonts/${FONT_NAME}" --wildcards '*.ttf'
fc-cache -f "/usr/share/fonts/nerd-fonts/${FONT_NAME}"

#### Example for enabling a System Unit File
systemctl disable gdm.service sddm.service 2>/dev/null || true
systemctl enable greetd.service
systemctl disable bootc-fetch-apply-updates.timer
systemctl enable podman.socket
systemctl enable --global oo7-daemon.service
systemctl enable --global gcr-ssh-agent.socket
