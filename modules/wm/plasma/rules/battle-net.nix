{
  den.aspects.wm.plasma = {
    homeManager = {
      programs.plasma.window-rules = [
        {
          description = "Battle.net";

          match = {
            title.value = "Battle.net";

            window-class = {
              value = "steam_proton";
              match-whole = false;
            };
          };

          apply = {
            screen = 1;
            desktops = "Desktop_3";
          };
        }
      ];
    };
  };
}
