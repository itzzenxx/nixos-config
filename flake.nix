{
  description = "NixOS multi-host configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    agenix.url = "github:ryantm/agenix";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      agenix,
      ...
    }:
    let
      mkUnstable =
        system:
        import nixpkgs-unstable {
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
          ];
        };
      };
    };
}
