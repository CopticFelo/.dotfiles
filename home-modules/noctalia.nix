{ ... }: {
  programs.noctalia = {
    enable = true;

    settings = {
      theme = {
        mode = "dark";
        source = "wallpaper";
        builtin = "ayu";
        templates = [
          "niri"
          "ghostty"
        ];
      };

      wallpaper = {
        enabled = true;
        directory = "/home/felo/.config/wallpapers";
        default.path = "/home/felo/.config/wallpapers/F42-01-night.jpg";
      };

      control_center = {
        hidden_tabs = [ "monitor" ];
      };

      shell = {
        corner_radius_scale = 0.4;
        polkit_agent = true;
      };

      widget = {
        spacer_3 = {
          type = "spacer";
        };
        clock.actions = {
          left = "panel-toggle control-center";
        };
      };

      bar.default = {
        font_scale = 1.1;
        position = "bottom";
        margin_ends = 0;
        start = [
          "workspaces"
          "wallpaper"
        ];
        end = [
          "tray"
          "clipboard"
          "bluetooth"
          "spacer_3"
          "network"
          "spacer_3"
          "battery"
          "spacer_3"
          "session"
        ];
      };
    };
  };
}
