{
  config,
  lib,
  pkgs,
  ...
}:

{
  age.secrets.userlogin = {
    file = ../secrets/userlogin.age;
    owner = "root";
  };

  users = {
    mutableUsers = false;
    users = {
      zen = {
        isNormalUser = true;
        hashedPasswordFile = config.age.secrets.userlogin.path;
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
