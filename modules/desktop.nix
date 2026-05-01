{
  config,
  lib,
  pkgs,
  ...
}:

{
  security.rtkit.enable = true;

  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    udev.packages = [ pkgs.yubikey-personalization ];
    pcscd.enable = true;
    pipewire = {
      enable = true;
      pulse.enable = true;
    };
    gnome = {
      core-apps.enable = true;
      core-developer-tools.enable = false;
      games.enable = false;
    };
  };

  programs.gnupg.agent.pinentryPackage = with pkgs; pinentry-gnome3;

  # Trim down the default GNOME install
  environment.gnome.excludePackages = with pkgs; [
    decibels
    epiphany
    gnome-connections
    gnome-tour
    gnome-music
    gnome-user-docs
    seahorse
    showtime
  ];

  # Desktop-specific packages
  environment.systemPackages = with pkgs; [
    htop
    fastfetch
  ];

  # bluetooth
  hardware.bluetooth.enable = true;

  # plymouth
  boot = {
    initrd.systemd.enable = true;
    plymouth = {
      enable = true;
      theme = "bgrt";
    };
    consoleLogLevel = 3;
    initrd.verbose = false;
    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "systemd.show_status=auto"
    ];
    loader.timeout = 0;
  };

}
