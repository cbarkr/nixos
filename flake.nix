{
  description = "My NixOS config";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nur,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";

      hosts = [
        "brick"
        "thinkpad"
      ];
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      nixosConfigurations = nixpkgs.lib.genAttrs hosts (
        name:

        nixpkgs.lib.nixosSystem {
          inherit system;

          modules = [
            ./hosts/${name}

            home-manager.nixosModules.home-manager

            {
              networking.hostName = name;
              nixpkgs.overlays = [ nur.overlays.default ];
            }
          ];
        }
      );
    };
}
