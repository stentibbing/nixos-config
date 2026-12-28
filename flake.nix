{
  description = "Sten's NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      mkHost =
        hostName:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./modules/common.nix
            ./hosts/${hostName}
            { networking.hostName = hostName; }
          ];
        };
    in
    {
      # `sudo nixos-rebuild switch --flake .` picks the entry matching the hostname
      nixosConfigurations = {
        t480s = mkHost "t480s";
        optiplex = mkHost "optiplex";
      };
    };
}
