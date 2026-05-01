{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix

    ../../modules/common.nix
    ../../modules/desktop.nix
    ../../modules/games.nix
    ../../modules/users.nix
  ];

  networking.hostName = "lavender";

  hardware.ipu6 = {
    enable = true;
    platform = "ipu6epmtl";
  };

  services = {
    fprintd.enable = true;
  };
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Set to the NixOS release you first installed on this machine.
  # Do NOT change this value after the initial install.
  system.stateVersion = "25.11";
}
