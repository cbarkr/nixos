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
      ./appearance.nix
      ./browser.nix
      ./default-applications.nix
      ./development.nix
      ./keebs.nix
      ./knowledge.nix
      ./media.nix
      ./rice.nix
    ];
  };
}
