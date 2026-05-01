{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Networking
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
    dnsmasq = {
      enable = true;
      settings = {
        # Forward all queries to stubby
        server = [
          "127.0.0.1#8053"
        ];

        # Only listen locally
        listen-address = [
          "127.0.0.1"
          "::1"
        ];
        bind-interfaces = true;

        # Caching
        cache-size = 1000;
        min-cache-ttl = 60;

        # Don't read /etc/resolv.conf (we're managing DNS ourselves)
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
    openssh.enable = true;
  };

  # Locale & timezone
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  # Common system packages available on every host
  environment.systemPackages = with pkgs; [
    vim
    wget
  ];

  programs = {
    gnupg.agent.enable = true;
    fish.enable = true;
  };

  # Allow unfree packages globally (remove if you prefer to stay fully free)
  nixpkgs.config.allowUnfree = true;

  # Enable flakes and the new nix CLI
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}
