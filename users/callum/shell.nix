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
        bindkey '^[[1;5D' backward-word # Ctrl + Left
        bindkey '^[[1;5C' forward-word  # Ctrl + Right
        bindkey '^H' backward-kill-word # Ctrl + Backspace
        bindkey '^[[3;5~' kill-word     # Ctrl + Delete
      '';
    };

    starship = {
      enable = true;

      settings = {
        sudo.disabled = false;
        time.disabled = false;
      };
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
