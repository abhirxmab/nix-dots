# /etc/nixos/modules/packages.nix
# System-wide packages (available to all users).
# Mapped from your Arch explicit package list (pkg-explicit.txt + pacman -Qqe).
#
# SKIPPED per your request:
#   - llama.cpp / ggml-cuda / cuda libs
#   - waydroid / waydroid-nvidia-bin
#   - docker, libvirt, qemu-full, virt-manager, virt-viewer (heavy virtualization)
#   - android-sdk, cachyos-*, edk2-ovmf, limine, mkinitcpio (Arch-specific)
#   - AUR/git-only: hyprland-preview-share-picker-git, umbriel-git, luciole-git,
#     caelestia-shell, flow-network-monitor-bin, gospeed-bin, handbrake-cli
#   - python dev deps: python-pem, python-pipx, python-pyopenssl, python-service-identity
#   - opencode (you manage separately)
#
# NOTE: Packages marked "?" may need name adjustment — check search.nixos.org if
# `nixos-rebuild` complains.

{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    # --- Shell / prompt ---
    zsh
    starship
    zoxide
    fzf
    eza
    fastfetch

    # --- Editor / term / tmux ---
    neovim
    tmux
    git
    nano
    kitty
    hyprland

    # --- File manager / launcher ---
    thunar
    yazi
    cliphist
    rofi

    # --- Media ---
    mpv
    swayimg
    ffmpeg-full
    imagemagick
    playerctl

    # --- System tools ---
    bat
    ncdu
    jq
    curl
    wget
    bun
    rclone
    yt-dlp
    shellcheck
    tree-sitter
    unzip
    smartmontools
    usbutils
    tcpdump
    nmap
    arp-scan
    evtest
    wev

    # --- Desktop / theming ---
    brightnessctl
    hypridle
    hyprlock
    wob
    grim
    slurp
    wl-clipboard
    pavucontrol
    qt6Packages.qt6ct
    nwg-look
    noto-fonts
    noto-fonts-color-emoji

    # --- Input method (fcitx5 on your Arch) ---
    fcitx5
    fcitx5-gtk
    qt6Packages.fcitx5-configtool

    # --- Wayland / portals ---
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
    xdg-desktop-portal-termfilechooser
    egl-wayland

    # --- Audio ---
    pipewire
    wireplumber

    # --- Messaging / browsers ---
    vesktop
    telegram-desktop
    vivaldi

    # --- Theming ---
    noctalia

    # --- Misc from your list ---
    btop
    cmatrix
    awww
    cava
    chafa
    fd
    gocryptfs
    keepassxc
    mpd
    mpd-mpris
    mpc
    scrcpy
    localsend
    udiskie
    upower
    power-profiles-daemon
    bluez
    iw
    tailscale
    sudo
    stow
    openssh

    # --- VM / passthrough (keep minimal; skip heavy stuff) ---
    # qemu-full skipped — too heavy. virt-manager/virt-viewer skipped.
    swtpm

    # --- NVIDIA (real hardware only — VM uses virtio) ---
    # Uncomment on your laptop install:
    # nvidia-utils
    # nvidia-prime
    # nvtop
  ];
}