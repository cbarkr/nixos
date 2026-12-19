{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common
    ../../modules/nvidia
    ../../modules/wireless
    ../../users/callum
  ];

  networking.hostName = "brick";

  system.stateVersion = "26.05";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
  };
}
