{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [ ./default.nix ];

  security.rtkit.enable = true;

  networking = {
    nameservers = [
      "127.0.0.1"
      "::1"
    ];
    networkmanager = {
      enable = true;
      dns = "none";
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
    printing.enable = true;
    dnsmasq = {
      enable = true;
      settings = {
        server = [
          "127.0.0.1#8053"
        ];
        listen-address = [
          "127.0.0.1"
          "::1"
        ];
        bind-interfaces = true;
        cache-size = 1000;
        min-cache-ttl = 60;
        no-resolv = true;
      };
    };
    stubby = {
      enable = true;
      settings = {
        resolution_type = "GETDNS_RESOLUTION_STUB";
        dns_transport_list = [ "GETDNS_TRANSPORT_TLS" ];
        tls_authentication = "GETDNS_AUTHENTICATION_REQUIRED";
        tls_query_padding_blocksize = 128;
        edns_client_subnet_private = 1;
        idle_timeout = 10000;
        listen_addresses = [
          {
            address_data = "127.0.0.1";
            port = 8053;
          }
        ];
        upstream_recursive_servers = [
          {
            address_data = "9.9.9.9";
            tls_auth_name = "dns.quad9.net";
            tls_pubkey_pinset = [
              {
                digest = "sha256";
                value = "i2kObfz0qIKCGNWt7MjBUeSrh0Dyjb0/zWINImZES+I=";
              }
            ];
          }
          {
            address_data = "149.112.112.112";
            tls_auth_name = "dns.quad9.net";
            tls_pubkey_pinset = [
              {
                digest = "sha256";
                value = "i2kObfz0qIKCGNWt7MjBUeSrh0Dyjb0/zWINImZES+I=";
              }
            ];
          }
          {
            address_data = "2620:fe::fe";
            tls_auth_name = "dns.quad9.net";
            tls_pubkey_pinset = [
              {
                digest = "sha256";
                value = "i2kObfz0qIKCGNWt7MjBUeSrh0Dyjb0/zWINImZES+I=";
              }
            ];
          }
          {
            address_data = "2620:fe::9";
            tls_auth_name = "dns.quad9.net";
            tls_pubkey_pinset = [
              {
                digest = "sha256";
                value = "i2kObfz0qIKCGNWt7MjBUeSrh0Dyjb0/zWINImZES+I=";
              }
            ];
          }
        ];
      };
    };
    chrony = {
      enable = true;
      servers = [
        "north-america.pool.ntp.org"
      ];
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
        };
      }
    ];
    gnupg.agent = {
      enable = true;
      pinentryPackage = with pkgs; pinentry-gnome3;
    };
    steam.enable = true;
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

  environment.systemPackages = with pkgs; [ ];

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
