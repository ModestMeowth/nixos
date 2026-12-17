{ den, lib, ... }:
let
  inherit (lib) mkDefault;
in
{
  den.aspects.svc.forgejo = {
    includes = with den.aspects; [ svc.postgres ];

    nixos =
      { config, ... }:
      let
        cfg = config.services.forgejo;
      in
      {
        services = {
          forgejo = {
            enable = true;
            database.type = "postgres";
            lfs.enable = mkDefault true;
          };

          postgresql = {
            ensureDatabases = [ cfg.database.name ];
            ensureUsers = [
              {
                name = cfg.database.user;
                ensureDBOwnership = true;
              }
            ];
          };
        };

        networking.firewall.allowedTCPPorts = [ cfg.settings.server.HTTP_PORT ];
      };
  };
}
