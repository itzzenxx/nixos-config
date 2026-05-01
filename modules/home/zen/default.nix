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

  home.packages = with pkgs; [
    ldns
    nixfmt
  ];

  programs = {
    fish = {
      enable = true;
      functions = {
        fish_greeting = ''
          printf "$(${pkgs.fortune}/bin/fortune|${pkgs.cowsay}/bin/cowsay)\n\n$(date)\n\n"
        '';
      };
    };
    fastfetch.enable = true;
    htop.enable = true;
  };
}
