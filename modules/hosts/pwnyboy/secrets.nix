{ inputs, ... }:
let
  sopsFile = inputs.self + /secrets/pwnyboy.sops.yaml;
in
{
  den.aspects.pwnyboy = {
    nixos = {
      sops.secrets = {
        "tskey" = {
          mode = "0440";
          group = "wheel";
          sopsFile = sopsFile;
        };

        "cache-priv-key" = {
          mode = "0440";
          group = "wheel";
          sopsFile = sopsFile;
        };

        "ha-nut-user" = {
          mode = "0440";
          group = "wheel";
        };

        "forgejo-admin-passwd" = {
          mode = "0400";
          owner = "forgejo";
          sopsFile = sopsFile;
        };

        "forgejo-mm-passwd" = {
          mode = "0400";
          owner = "forgejo";
          sopsFile = sopsFile;
        };

        "forgejo-runner-token" = {
          mode = "0400";
          owner = "forgejo";
          sopsFile = sopsFile;
        };
      };
    };
  };
}
