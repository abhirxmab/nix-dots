# /etc/nixos/modules/hyprland.nix
# Hyprland setup — uses Lua config (hyprlang dropped in 0.57+).
#
# Hyprland reads ~/.config/hypr/hyprland.lua (linked from your dots repo).
# Launch Hyprland from TTY after login.

{ config, pkgs, lib, ... }:

{
  hardware.graphics.enable = true;

  # Hyprland is Wayland-native — no X11 server needed at system level.
  # Disable to avoid pulling in a display manager/greeter.
  services.xserver.enable = false;
}