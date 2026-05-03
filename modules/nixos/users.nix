{
  config,
  lib,
  pkgs,
  ...
}:

{
  age.secrets.userlogin = {
    file = ../../secrets/userlogin.age;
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
          "libvirtd"
        ];
        shell = pkgs.fish;
      };
      root = {
        isSystemUser = true;
        extraGroups = [
          "wheel"
        ];
        shell = pkgs.fish;
      };
    };
  };
}
