{ ... }:

{
  programs = {
    fastfetch = {
      enable = true;

      settings.modules = [
        "os"
        "host"
        "de"
        "wm"
        "kernel"
        "terminal"
        "shell"
        "cpu"
        "gpu"
        "disk"
        "memory"
        "swap"
      ];
    };

    nnn = {
      enable = true;
      enableBashIntegration = true;
    };
  };
}
