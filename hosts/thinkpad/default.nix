{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common
    ../../modules/wireless
    ../../users/callum
  ];

  networking.hostName = "thinkpad";

  system.stateVersion = "26.05";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
  };
}
