{ pkgs, ... }:

{
  programs = {
    vscodium = {
      enable = true;
      mutableExtensionsDir = false;

      profiles.default = {
        extensions = with pkgs.vscode-extensions; [
          astral-sh.ty
          github.vscode-pull-request-github
          hashicorp.terraform
          jdinhlife.gruvbox
          jnoortheen.nix-ide
          ms-python.python
          oderwat.indent-rainbow
          vue.volar
          waderyan.gitblame
        ];

        userSettings = {
          "editor.fontFamily" = "'IosevkaTerm Nerd Font', monospace";
          "editor.fontSize" = 14;
          "editor.fontLigatures" = true;
          "git.confirmSync" = false;
          "gitblame.ignoreWhitespace" = true;
          "gitblame.inlineMessageEnabled" = true;
          "python.languageServer" = "None";
          "terminal.integrated.fontFamily" = "'IosevkaTerm Nerd Font', monospace";
          "ty.diagnosticMode" = "off";
          "workbench.colorTheme" = "Gruvbox Dark Hard";
        };
      };
    };

    git = {
      enable = true;

      # Yes, I realize this is already public knowledge;
      # however, please do not email me unless absolutely necessary
      settings = {
        user = {
          name = "cbarkr";
          email = "cbarkr@gmail.com";
        };

        init = {
          defaultBranch = "main";
        };

        pull = {
          rebase = true;
        };

        push = {
          autoSetupRemote = true;
        };
      };
    };

    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
