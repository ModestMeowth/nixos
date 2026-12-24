{lib, ...}:
let
  inherit (lib) mkDefault;
in
{
  den.aspects.virt.k3s = {
    nixos = {
      services.k3s = {
        enable = true;
        role = mkDefault "server";
      };

      networking.firewall.allowedTCPPorts = [ 6443 ];
    };
  };
}
