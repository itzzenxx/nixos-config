{
  description = "NixOS multi-host configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.0.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      agenix,
      lanzaboote,
      ...
    }:
    let
      mkUnstable =
        system:
        import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
    in
    {
      nixosConfigurations = {
        lavender = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          # specialArgs passes extra values into every module's function arguments
          specialArgs = {
            pkgs-unstable = mkUnstable "x86_64-linux";
          };
          modules = [
            ./hosts/lavender/default.nix

            agenix.nixosModules.default
            { environment.systemPackages = [ agenix.packages.x86_64-linux.default ]; }

            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true; # reuse the system nixpkgs
              home-manager.useUserPackages = true; # install into users' profiles
            }

            lanzaboote.nixosModules.lanzaboote
            (
              { pkgs, lib, ... }:
              {

                environment.systemPackages = with pkgs; [
                  sbctl
                ];
                boot = {
                  loader.systemd-boot.enable = lib.mkForce false;
                  lanzaboote = {
                    enable = true;
                    pkiBundle = "/var/lib/sbctl";
                  };
                };
              }
            )
          ];
        };
        lulu = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          # specialArgs passes extra values into every module's function arguments
          specialArgs = {
            pkgs-unstable = mkUnstable "x86_64-linux";
          };
          modules = [
            ./hosts/lulu/default.nix

            agenix.nixosModules.default
            { environment.systemPackages = [ agenix.packages.x86_64-linux.default ]; }

            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true; # reuse the system nixpkgs
              home-manager.useUserPackages = true; # install into users' profiles
            }

            lanzaboote.nixosModules.lanzaboote
            (
              { pkgs, lib, ... }:
              {

                environment.systemPackages = with pkgs; [
                  sbctl
                ];
                boot = {
                  loader.systemd-boot.enable = lib.mkForce false;
                  lanzaboote = {
                    enable = true;
                    pkiBundle = "/var/lib/sbctl";
                  };
                };
              }
            )
          ];
        };
      };
    };
}
