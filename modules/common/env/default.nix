{ pkgs, ... }:

{
  # System packages (use https://search.nixos.org/ to find packages + options)
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    curl
    jq
    yq
    fd
    tree
    htop
    lsof
    tcpdump
    pciutils
    iw
    python3
    zip
    unzip
    gzip
    nixfmt
  ];
}
