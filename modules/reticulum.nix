{
  pkgs,
  ...
}:
{
  networking.firewall.allowedUDPPorts = [
    29716
    29717
    42671
  ];

  environment.systemPackages = [
    (pkgs.python3.withPackages (ps: [
      ps.rns
      ps.lxmf
      ps.nomadnet
    ]))
    pkgs.adafruit-nrfutil
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "python3.14-ecdsa-0.19.2"
  ];

  # nixpkgs.overlays = [
  #   (import ../overlays/reticulum.nix)
  # ];
}
