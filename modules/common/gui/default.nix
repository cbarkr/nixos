{ ... }:

{
  services = {
    # X11 windowing
    xserver.enable = true;

    # KDE plasma
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;
  };

  programs = {
    # hyprland
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
  };
}
