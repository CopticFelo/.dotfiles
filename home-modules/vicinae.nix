{ ... }: {
  programs.vicinae = {
    enable = true; # default: false
    systemd = {
      enable = true; # default: false
      autoStart = true; # default: true (if systemd.enable is true)
    };
    settings = {
      font = {
        normal = {
          family = "AurulentSansM Nerd Font";
        };
      };
      theme = {
        light = {
          name = "noctalia";
        };
        dark = {
          name = "ayu-dark";
        };
      };
      launcher_window = {
        compact_mode = {
          enabled = true;
        };
        layer_shell = {
          layer = "overlay";
        };
      };
    };
  };
}
