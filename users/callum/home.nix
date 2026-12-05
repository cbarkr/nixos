{ pkgs, ... }:

{
  imports = [
    ./home/appearance.nix
    ./home/applications.nix
    ./home/browser.nix
    ./home/development.nix
    ./home/hyprland.nix
    ./home/rice.nix
  ];
}
