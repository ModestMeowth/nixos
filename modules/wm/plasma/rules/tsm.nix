{
  den.aspects.wm.plasma = {
    homeManager = {
      programs.plasma.window-rules = [
        {
          description = "TSM";

          match.window-class = {
            value = "TradeSkillMaster";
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
