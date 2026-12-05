{ pkgs, ... }:

{
  home = {
    packages = with pkgs; [
      # Notes
      obsidian

      # Media
      obs-studio
      vlc

      # Keebs
      vial
    ];

    sessionVariables = {
      BROWSER = "librewolf";
      EDITOR = "codium";
      VISUAL = "codium";
    };
  };

  xdg = {
    enable = true;

    mimeApps = {
      enable = true;

      defaultApplications = {
        "audio" = "org.kde.elisa.desktop";
        "image" = "org.kde.gwenview.desktop";
        "video" = "vlc.desktop";
        "text/plain" = "codium.desktop";
        "text/markdown" = "codium.desktop";
        "text/html" = "librewolf.desktop";
        "x-scheme-handler/http" = "librewolf.desktop";
        "x-scheme-handler/https" = "librewolf.desktop";
        "x-scheme-handler/about" = "librewolf.desktop";
        "x-scheme-handler/unknown" = "librewolf.desktop";
      };
    };
  };
}
