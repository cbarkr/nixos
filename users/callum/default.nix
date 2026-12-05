{ ... }:

{
  users.users.callum = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  home-manager.users.callum = {
    home.stateVersion = "26.05";

    imports = [
      ./home.nix
    ];
  };
}
