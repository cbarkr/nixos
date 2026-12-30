{ ... }:

{
  networking = {
    firewall.enable = true;
    networkmanager.enable = true;
  };

  services = {
    tailscale.enable = true;

    # NOTE: May have to enable systemd-resolved for this to work
    # REF: https://discourse.nixos.org/t/connected-to-mullvadvpn-but-no-internet-connection/35803
    mullvad-vpn.enable = true;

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
