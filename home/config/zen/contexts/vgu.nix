_:

let
  container = {
    color = "red";
    icon = "briefcase";
    id = 2;
  };

  space = {
    icon = "📚️";
    container = container.id;
    position = 2000;
    theme = {
      type = "gradient";
      colors = [
        {
          red = 242;
          green = 115;
          blue = 123;
          algorithm = "floating";
          type = "explicit-lightness";
          lightness = 70;
          position = {
            x = 220;
            y = 187;
          };
        }
      ];
      opacity = 0.3;
    };
  };

  pins = {
    "Gmail" = {
      container = container.id;
      url = "https://mail.google.com/";
      isEssential = true;
      position = 201;
    };
    "Gemini" = {
      container = container.id;
      url = "https://gemini.google.com/";
      isEssential = true;
      position = 202;
    };
  };
in

{
  programs.zen-browser.profiles.default = {
    containers.VGU = container;
    spaces.VGU = space // {
      inherit pins;
    };
  };
}
