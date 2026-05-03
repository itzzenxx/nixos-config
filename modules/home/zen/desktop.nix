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

  home.packages = with pkgs; [
    vlc
    yubioath-flutter
    signal-desktop
    newsflash
    pika-backup
    gnomeExtensions.alphabetical-app-grid
    kdePackages.kleopatra
    libreoffice
    ledger-live-desktop
    monero-gui
    gimp
    inkscape
    space-cadet-pinball
    openttd
    nicotine-plus
    qbittorrent
  ];

  dconf.settings = {
    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = [
        "AlphabeticalAppGrid@stuarthayhurst"
      ];
    };
    "org/gnome/Console" = {
      theme = "auto";
    };
  };

  programs = {
    home-manager.enable = true;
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
        ExtensionSettings = {
          "uBlock0@raymondhill.net" = {
            default_area = "navbar";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            installation_mode = "force_installed";
            private_browsing = true;
          };
        };
        FirefoxHome = {
          Search = true;
          TopSites = false;
          SponsoredTopSites = false;
          Highlights = false;
          Pocket = false;
          Stories = false;
          SponsoredPocket = false;
          SponsoredStories = false;
          Snippets = false;
          Locked = true;
        };
        SearchEngines = {
          Default = "DuckDuckGo";
          Remove = [
            "Google"
            "Bing"
            "Amazon.com"
            "Wikipedia (en)"
            "Perplexity"
            "eBay"
          ];
        };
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
    };
  };
}
