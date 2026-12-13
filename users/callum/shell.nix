{ pkgs, ... }:

{
  programs = {
    bash = {
      enable = true;

      enableCompletion = true;
    };

    zsh = {
      enable = true;

      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      initContent = ''
        bindkey '^[[1;5D' backward-word
        bindkey '^[[1;5C' forward-word
      '';
    };

    starship.enable = true;

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
