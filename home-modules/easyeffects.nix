{ ... }: {
  services.easyeffects = {
    enable = true;
    preset = {
      output = "macaudio-preset";
    };
    extraPresets = {
      macaudio-preset = {
        output = {
          blocklist = [ ];
          "plugins_order" = [
            "filter#0"
          ];
          soe."filter#0" = {
            bypass = false;
            type = 5;
          };
        };
      };
    };
  };
}
