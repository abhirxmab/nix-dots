# /etc/nixos/configuration.nix
# Modular NixOS config mirroring your Arch (Hyprland) setup.
# Import order matters: hardware first, then modules.
#
# Apply: sudo nixos-rebuild switch

{ config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix

      # Modules
      ./modules/packages.nix
      ./modules/services.nix
      ./modules/hyprland.nix
      ./modules/users.nix
    ];

  # ============================================================
  # Boot / system
  # ============================================================
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  services.openssh.enable = true;

  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_IN";

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # ============================================================
  # Home Manager (standalone, already installed for jane)
  # ============================================================
  # programs.home-manager is not available on this NixOS version;
  # home-manager is installed as a user package and run via
  #   home-manager switch
  # from ~/.config/home-manager/home.nix
}