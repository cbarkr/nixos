{
  config,
  lib,
  pkgs,
  ...
}:

{
  virtualisation = {
    docker = {
      enable = true;
      enableOnBoot = true;
      autoPrune.enable = true;
    };
  };

  # Add admins to the `docker` group
  users.groups.docker.members = lib.attrNames (
    lib.filterAttrs (_: user: user.isNormalUser) config.users.users
  );

  environment.systemPackages = with pkgs; [
    docker
    docker-compose
  ];
}
