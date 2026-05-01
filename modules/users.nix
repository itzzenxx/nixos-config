{
  config,
  lib,
  pkgs,
  ...
}:

{
  users.users.zen = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    packages = with pkgs; [ ];
    shell = pkgs.fish;
  };

  home-manager.users.zen = import ./home.nix;
}
