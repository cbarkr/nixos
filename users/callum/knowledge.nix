{ pkgs, ... }:

{
  # Configuration managed in vault's Git repo already,
  # don't need home manager to manage it for me
  home.packages = with pkgs; [
    obsidian
  ];
}
