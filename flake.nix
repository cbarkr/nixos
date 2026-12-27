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
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      nixosConfigurations = {
        brick = nixpkgs.lib.nixosSystem {
          inherit system;

          modules = [
            ./hosts/brick

            home-manager.nixosModules.home-manager

            { nixpkgs.overlays = [ nur.overlays.default ]; }
          ];
        };

        thinkpad = nixpkgs.lib.nixosSystem {
          inherit system;

          modules = [
            ./hosts/thinkpad

            home-manager.nixosModules.home-manager

            { nixpkgs.overlays = [ nur.overlays.default ]; }
          ];
        };
      };
    };
}
