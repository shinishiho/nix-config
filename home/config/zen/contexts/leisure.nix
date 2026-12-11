_:

let
  container = {
    color = "blue";
    icon = "chill";
    id = 4;
  };

  space = {
    icon = "🎵";
    container = container.id;
    position = 3000;
    theme = {
      type = "gradient";
      colors = [
        {
          red = 75;
          green = 231;
          blue = 210;
          algorithm = "floating";
          type = "explicit-lightness";
          lightness = 60;
          position = {
            x = 147;
            y = 195;
          };
        }
      ];
      opacity = 0.3;
    };
  };

  pins = {
    "YouTube" = {
      container = container.id;
      url = "https://www.youtube.com/";
      isEssential = true;
      position = 301;
    };
    "Facebook" = {
      container = container.id;
      url = "https://www.facebook.com/";
      isEssential = true;
      position = 302;
    };
  };
in

{
  programs.zen-browser.profiles.default = {
    containers.Relax = container;
    spaces.Leisure = space // {
      inherit pins;
    };
  };
}
