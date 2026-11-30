{
  den.aspects.hw.razer = {
    nixos =
      {lib, pkgs, ...}:
      let
        inherit (lib) mkDefault;
      in
      {
        hardware.openrazer = {
          enable = true;
          batteryNotifier.enable = mkDefault false;
        };

        environment.systemPackages = [ pkgs.openrazer-daemon ];
      };
  };
}
