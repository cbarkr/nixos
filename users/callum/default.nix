{ pkgs, ... }:

{
  # Explicitly enabled here so `shell = pkgs.zsh` doesn't complain
  programs.zsh.enable = true;

  users.users.callum = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.zsh;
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
      ./shell.nix
    ];
  };
}
