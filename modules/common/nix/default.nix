{ lib, ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix = {
    # Allow "experimental" features
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Perform garbage collection weekly to reduce disk usage
    gc = {
      automatic = lib.mkDefault true;
      dates = lib.mkDefault "weekly";
      options = lib.mkDefault "--delete-older-than 7d";
    };
  };
}
