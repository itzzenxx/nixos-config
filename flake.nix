{
  description = "NixOS multi-host configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... }:
    let
      mkUnstable = system: import nixpkgs-unstable {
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

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;   # reuse the system nixpkgs
            home-manager.useUserPackages = true;  # install into users' profiles
          }
        ];
      };
    };
  };
}
