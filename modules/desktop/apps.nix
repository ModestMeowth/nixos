{
  den.aspects.desktop =
    {
      nixos =
        { pkgs, ... }:
        {
          environment.systemPackages = with pkgs; [
            kitty
          ];

          services.gvfs.enable = true;
        };

      homeManager =
        { pkgs, ... }:
        {
          home.packages = with pkgs; [
            imv
            libnotify
            ncdu
            signal-desktop
            wiremix
            wireshark
          ];

          services = {
            kdeconnect = {
              enable = true;
              indicator = true;
            };
          };
        };
    };
}
