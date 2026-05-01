# This file is the home-manager configuration for the `zen` user.
# It receives the same arguments as any NixOS module, plus `pkgs-unstable`
# if you pass it through (see note below).
{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  home.stateVersion = "25.11"; # match your system.stateVersion

  # Packages managed by home-manager (user-level, not system-wide)
  home.packages = with pkgs; [ ];

  programs = {
    home-manager.enable = true;
    fish = {
      enable = true;
      functions = {
        fish_greeting = "";
      };
    };
    htop.enable = true;
  };
}
