{
  config,
  lib,
  pkgs,
  ...
}:

{
  users = {
    mutableUsers = false;
    users = {
      zen = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
        ];
        packages = with pkgs; [ ];
        shell = pkgs.fish;
      };
      root = {
        isSystemUser = true;
        extraGroups = [
          "wheel"
        ];
        packages = with pkgs; [ ];
        shell = pkgs.fish;
      };
    };
  };

  home-manager.users = {
    zen = import ./home/zen.nix;
    root = import ./home/root.nix;
  };
}
