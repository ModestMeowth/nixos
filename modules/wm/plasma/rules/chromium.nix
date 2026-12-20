{
  den.aspects.wm.plasma = {
    homeManager = {
      programs.plasma.window-rules = [
        {
          description = "chromium-personal";

          match.window-class = {
            value = "chromium-browser";
            match-whole = false;
          };

          apply = {
            desktops = "Desktop_1";
          };
        }
      ];
    };
  };
}
