{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [ ./default.nix ];

  age.secrets.yubikey = {
    file = ../../secrets/yubikey.age;
    owner = "root";
  };

  networking = {
    nameservers = [ ];
    stevenblack.enable = true;
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
      ethernet.macAddress = "random";
      wifi = {
        backend = "iwd";
        macAddress = "random";
        powersave = true;
        scanRandMacAddress = true;
      };
    };
  };

  services = {
    tor.enable = true;
    printing.enable = true;
    resolved = {
      enable = true;
      settings.Resolve = {
        DNSSEC = "allow-downgrade";
        Domains = [ ];
        DNSOverTLS = "opportunistic";
        FallbackDNS = [
          "9.9.9.9#dns.quad9.net"
          "2620:fe::fe#dns.quad9.net"
          "149.112.112.112#dns.quad9.net"
          "2620:fe::9#dns.quad9.net"
        ];
      };
    };
    chrony = {
      enable = true;
      enableNTS = true;
      servers = [
        "time.cloudflare.com"
        "ntppool1.time.nl"
        "nts.netnod.se"
        "ptbtime1.ptb.de"
        "time.dfm.dk"
        "time.cifelli.xyz"
      ];
    };
  };

  security = {
    apparmor = {
      enable = true;
      enableCache = true;
    };
    tpm2.enable = true;
    rtkit.enable = true;
    pam = {
      enableFscrypt = true;
      services = {
        login.u2fAuth = true;
        sudo.u2fAuth = true;
      };
      u2f = {
        enable = true;
        settings = {
          authfile = config.age.secrets.yubikey.path;
          cue = true;
          interactive = false;
          origin = "pam://yubi";
        };
      };
    };
  };

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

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
      gnome-browser-connector.enable = false;
    };
    mullvad-vpn = {
      enable = true;
      package = with pkgs; mullvad-vpn;
    };
  };

  programs = {
    dconf.profiles.user.databases = [
      {
        settings = {
          "org/gnome/mutter" = {
            experimental-features = [
              "scale-monitor-framebuffer"
              "variable-refresh-rate"
              "xwayland-native-scaling"
              "autoclose-xwayland"
            ];
          };
          "org/virt-manager/virt-manager/connections" = {
            autoconnect = [ "qemu:///system" ];
            uris = [ "qemu:///system" ];
          };
        };
      }
    ];
    gnupg.agent = {
      enable = true;
      pinentryPackage = with pkgs; pinentry-gnome3;
    };
    steam.enable = true;
    virt-manager.enable = true;
  };

  virtualisation = {
    libvirtd.enable = true;
    spiceUSBRedirection.enable = true;
  };

  environment = {
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      QT_QPA_PLATFORM = "wayland";
    };
    gnome.excludePackages = with pkgs; [
      decibels
      epiphany
      gnome-connections
      gnome-tour
      gnome-music
      gnome-user-docs
      seahorse
      showtime
    ];
    systemPackages = with pkgs; [ ];
  };

  hardware = {
    bluetooth.enable = true;
    ledger.enable = true;
    steam-hardware.enable = true;
  };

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

  nixpkgs.config.allowUnfree = true;
}
