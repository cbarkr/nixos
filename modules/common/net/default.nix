{ ... }:

{
  networking = {
    firewall.enable = true;
    networkmanager.enable = true;
  };

  services = {
    tailscale.enable = true;

    avahi = {
      enable = true;
      nssmdns4 = true;

      settings.publish = {
        "disable-publishing" = false;
        "disable-user-service-publishing" = false;
        "publish-addresses" = true;
      };
    };
  };
}
