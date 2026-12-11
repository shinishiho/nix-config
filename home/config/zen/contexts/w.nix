_:

let
  container = {
    color = "turquoise";
    icon = "fingerprint";
    id = 1;
  };

  space = {
    icon = "🏡";
    container = container.id;
    position = 1000;
    theme = {
      type = "gradient";
      colors = [
        {
          red = 107;
          green = 118;
          blue = 148;
          algorithm = "floating";
          type = "explicit-lightness";
          lightness = 50;
          position = {
            x = 81;
            y = 84;
          };
        }
      ];
      opacity = 0.3;
    };
  };

  pins = {
    "GitHub" = {
      container = container.id;
      url = "https://github.com/";
      isEssential = true;
      position = 101;
    };
    "Claude" = {
      container = container.id;
      url = "https://claude.ai/";
      isEssential = true;
      position = 102;
    };
  };
in

{
  programs.zen-browser.profiles.default = {
    containers.W = container;
    spaces.W = space // {
      inherit pins;
    };
  };
}
