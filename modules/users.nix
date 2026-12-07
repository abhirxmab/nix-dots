# /etc/nixos/modules/users.nix
# User accounts.

{ config, pkgs, lib, ... }:

{
  users.users."jane" = {
    isNormalUser = true;
    description = "Darcy";
    extraGroups = [ "networkmanager" "wheel" "input" "video" "audio" ];
    shell = pkgs.zsh;
    ignoreShellProgramCheck = true;  # zsh managed by Home Manager
  };

  # Set a password for jane: sudo passwd jane
}