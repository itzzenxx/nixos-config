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

  # Set to the NixOS release you first installed on this machine.
  # Do NOT change this value after the initial install.
  system.stateVersion = "25.11";
}
