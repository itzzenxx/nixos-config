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

  networking.hostName = "lulu";

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelParams = [
      "pcie_aspm=force"
      "pcie_aspm.policy=performance"
    ];
  };

  hardware.graphics.enable = true;
  services.fwupd.enable = true;

  # Set to the NixOS release you first installed on this machine.
  # Do NOT change this value after the initial install.
  system.stateVersion = "25.11";
}
