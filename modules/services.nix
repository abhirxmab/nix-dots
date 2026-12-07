# /etc/nixos/modules/services.nix
# System services.

{ config, pkgs, lib, ... }:

{
  # --- Audio: Pipewire (matches your Arch pipewire setup) ---
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # --- Bluetooth ---
  hardware.bluetooth.enable = true;

  # --- Power / thermal ---
  services.power-profiles-daemon.enable = true;

  # --- UPS / power ---
  services.upower.enable = true;

  # --- Firewall ---
  networking.firewall.enable = true;
  # networking.firewall.allowedTCPPorts = [ ... ];

  # --- ZRAM (your Arch has zram-generator) ---
  # zram-generator is not a NixOS service; use kernel zram instead or
  # add via home-manager if desired.
}