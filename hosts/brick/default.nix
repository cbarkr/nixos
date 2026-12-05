{ ... }:

{
  imports = [
    # Include the results of the hardware scan
    ./hardware-configuration.nix

    # Include the common modules
    ../../modules/common

    # Include the Nvidia modules
    ../../modules/nvidia

    # Include the wireless modules
    ../../modules/wireless

    # Include the users
    ../../users
  ];

  networking.hostName = "brick";

  system.stateVersion = "26.05";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
  };
}
