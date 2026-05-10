# This file is the home-manager configuration for the `zen` user.
# It receives the same arguments as any NixOS module, plus `pkgs-unstable`
# if you pass it through (see note below).
{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  imports = [ ./default.nix ];

  home = {
    packages = with pkgs; [
      bleachbit
      dconf-editor
      gnomeExtensions.alphabetical-app-grid
      gnomeExtensions.appindicator
      gnomeExtensions.caffeine
      gnomeExtensions.removable-drive-menu
      vlc
      yubioath-flutter
      signal-desktop
      pika-backup
      kdePackages.kleopatra
      libreoffice
      ledger-live-desktop
      monero-gui
      gimp
      inkscape
      qbittorrent
      space-cadet-pinball
      openttd
      nicotine-plus
    ];
    file.".local/share/icons/Adwaita".source = with pkgs; "${adwaita-icon-theme}/share/icons/Adwaita";
  };

  dconf.settings = {
    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = [
        "AlphabeticalAppGrid@stuarthayhurst"
        "appindicatorsupport@rgcjonas.gmail.com"
        "caffeine@patapon.info"
        "drive-menu@gnome-shell-extensions.gcampax.github.com"
      ];
    };
    "org/gnome/Console" = {
      theme = "auto";
    };
  };

  programs = {
    home-manager.enable = true;
    gpg = {
      enable = true;
      scdaemonSettings.disable-ccid = true;
    };
    git = {
      enable = true;
      settings.user = {
        name = "zen";
        email = "itzzen@itzzen.net";
      };
    };
    firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";
      policies = {
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        SearchEngines.Default = "DuckDuckGo";
      };
    };
    thunderbird.enable = true;
    vscode = {
      enable = true;
      profiles.default = {
        enableUpdateCheck = false;
        userSettings = {
          chat.disableAIFeatures = true;
          chat.agent.enabled = false;
          telemetry.telemetryLevel = "off";
          telemetry.feedback.enabled = false;
          telemetry.editStats.enabled = false;
          workbench.sideBar.location = "right";
          workbench.activityBar.compact = true;
          workbench.colorTheme = "Light 2026";
        };
      };
    };
    keepassxc.enable = true;
    discord.enable = true;
    obsidian.enable = true;
    yt-dlp = {
      enable = true;
      package = with pkgs; yt-dlp-light;
    };
    prismlauncher.enable = true;
  };

  services = {
    syncthing = {
      enable = true;
      settings.options = {
        urAccepted = -1;
      };
    };
  };

  xdg = {
    enable = true;
    autostart = {
      enable = true;
      entries = with pkgs; [
        (pkgs.writeText "discord-autostart.desktop" ''
          [Desktop Entry]
          Exec=Discord --start-minimized
          Icon=discord
          Name=Discord
          StartupWMClass=discord
          Type=Application
          Version=1.5
        '')
        "${keepassxc}/share/applications/org.keepassxc.KeePassXC.desktop"
        "${mullvad-vpn}/share/applications/mullvad-vpn.desktop"
        "${signal-desktop}/share/applications/signal.desktop"
      ];
      readOnly = true;
    };
  };
}
