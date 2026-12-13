{ pkgs, ... }:

{
  programs = {
    bash = {
      enable = true;

      enableCompletion = true;
    };

    zsh = {
      enable = true;

      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
    };

    starship.enable = true;

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
