{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Pipewire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # GNOME + GDM
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    udev.packages = [ pkgs.yubikey-personalization ];
    pcscd.enable = true;
  };

  # VPN
  services.mullvad-vpn = {
      enable = true;
      package = pkgs.mullvad-vpn;
  };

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

  # Trim down the default GNOME install
  services.gnome = {
    core-apps.enable = true;
    core-developer-tools.enable = false;
    games.enable = false;
  };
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
}
