{
  config,
  lib,
  ...
}:

with lib;

let
  cfg = config.myModules.darwin.system;
in
{
  options.myModules.darwin.system = {
    enable = mkEnableOption "Darwin system defaults";
  };

  config = mkIf cfg.enable {
    system.defaults = {
      dock = {
        autohide = true;
        show-recents = false;
        launchanim = true;
        orientation = "bottom";
        tilesize = 60;
      };

      finder = {
        AppleShowAllExtensions = true;
        ShowPathbar = true;
        ShowStatusBar = true;
      };

      NSGlobalDomain = {
        AppleShowAllExtensions = true;
        InitialKeyRepeat = 14;
        KeyRepeat = 1;
        # Disable press-and-hold for keys in favor of key repeat
        ApplePressAndHoldEnabled = false;
        NSWindowShouldDragOnGesture = true;
        NSAutomaticWindowAnimationsEnabled = false;
      };

      trackpad = {
        Clicking = true;
        Dragging = true;
      };

      CustomUserPreferences = {
        # Spotlight "related content" (rule Custom.relatedContents): sends typed queries to *.smoot.apple.com.
        # ponytail: replaces the whole rule list; that is the only rule on macOS 27, append others if Apple adds more
        "com.apple.Spotlight".EnabledPreferenceRules = [ ];
        "com.apple.AdLib" = {
          allowIdentifierForAdvertising = false;
          allowApplePersonalizedAdvertising = false;
        };
      };
    };
  };
}
