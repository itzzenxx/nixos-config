{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/desktop.nix
  ];

  home-manager.users = {
    zen = import ../../modules/home/zen/desktop.nix;
    root = import ../../modules/home/root/desktop.nix;
  };

  networking.hostName = "lavender";

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  hardware = {
    enableRedistributableFirmware = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
      ];
    };
    ipu6 = {
      enable = true;
      platform = "ipu6epmtl";
    };
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  services = {
    fprintd.enable = true;
    fwupd.enable = true;
  };

  # Set to the NixOS release you first installed on this machine.
  # Do NOT change this value after the initial install.
  system.stateVersion = "25.11";
}
