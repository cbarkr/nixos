{ pkgs, ... }:

{
  home = {
    packages = with pkgs; [
      nerd-fonts.fira-code
      nerd-fonts.iosevka-term
      nerd-fonts.jetbrains-mono
      noto-fonts
    ];

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      package = pkgs.capitaine-cursors;
      name = "capitaine-cursors";
      size = 24;
    };
  };

  xdg = {
    enable = true;

    configFile = {
      "konsolerc".source = ./config/konsole/konsolerc;
    };

    dataFile = {
      "konsole/Gruvbox.profile".source = ./config/konsole/Gruvbox.profile;
      "konsole/Gruvbox.colorscheme".source = ./config/konsole/Gruvbox.colorscheme;
    };
  };

  fonts.fontconfig.enable = true;

  gtk = {
    enable = true;

    font = {
      name = "IosevkaTerm Nerd Font";
      size = 12;
    };

    iconTheme = {
      package = pkgs.gruvbox-plus-icons;
      name = "Gruvbox-Plus-Dark";
    };

    theme = {
      package = pkgs.gruvbox-gtk-theme;
      name = "Gruvbox-Dark-B";
    };
  };
}
