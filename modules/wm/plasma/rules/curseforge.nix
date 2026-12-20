{
  den.aspects.wm.plasma = {
    homeManager = {
      programs.plasma.window-rules = [
        {
          description = "Curseforge";

          match.window-class = {
            value = "curseforge";
            match-whole = false;
          };

          apply = {
            screen = 1;
            desktops = "Desktop_4";
          };
        }
      ];
    };
  };
}
