{ ... }: {
  programs.noctalia = {
    enable = true;
    settings = {
      config_version = 20;
      theme = {
        mode = "dark";
        source = "wallpaper";
        builtin = "ayu";
        templates = {
          builtin_ids = [
            "ghostty"
            "kcolorscheme"
            "luciole"
            "niri"
            "btop"
          ];
          community_ids = [
            "discord"
            "vicinae"
            "lazygit"
          ];
        };
        wallpaper_scheme = "m3-monochrome";
      };

      wallpaper = {
        enabled = true;
        directory = "/home/felo/.config/wallpapers";
        default.path = "/home/felo/.config/wallpapers/wallhaven-p8zo6m_2560x1600.png";
      };

      control_center = {
        hidden_tabs = [ "monitor" ];
      };

      shell = {
        corner_radius_scale = 0.4;
        polkit_agent = true;
      };

      plugins = {
        enabled = [ "yocraft/battery-widget" ];
      };

      location = {
        auto_locate = true;
      };

      lockscreen_widgets = {
        enabled = true;
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        schema_version = 2;
        widget = {
          "lockscreen-login-box@eDP-1" = {
            box_height = 70;
            box_width = 400;
            cx = 800;
            cy = 769;
            output = "eDP-1";
            placement_height = 1000;
            placement_width = 1600;
            rotation = 0;
            settings = {
              background_color = "surface_container";
              background_opacity = 0.6;
              background_radius = 12;
              center_password_text = true;
              input_opacity = 0.6;
              input_radius = 12;
              layout = "compact";
              show_caps_lock = false;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = false;
              show_session_buttons = true;
              show_unlock_hint = false;
              show_weather = true;
            };
            type = "login_box";
          };
          lockscreen-widget-0000000000000001 = {
            box_height = 0;
            box_width = 0;
            cx = 800;
            cy = 196;
            output = "eDP-1";
            placement_height = 1000;
            placement_width = 1600;
            rotation = 0;
            settings = {
              background = false;
              clock_style = "digital";
              font_family = "AurulentSansM Nerd Font Mono";
              format = "{:%I:%M %p}";
            };
            type = "clock";
          };
          lockscreen-widget-0000000000000002 = {
            box_height = 64;
            box_width = 80;
            cx = 800;
            cy = 260;
            output = "eDP-1";
            placement_height = 1000;
            placement_width = 1600;
            rotation = 0;
            settings = {
              background = false;
              battery = "custom";
              battery_name = "macsmc_battery";
            };
            type = "yocraft/battery-widget:widget";
          };
        };
        widget_order = [
          "lockscreen-login-box@eDP-1"
          "lockscreen-widget-0000000000000001"
          "lockscreen-widget-0000000000000002"
        ];
      };

      widget = {
        spacer_3 = {
          type = "spacer";
        };
        keyboard_layout = {
          show_glyph = false;
        };
        tray = {
          drawer = true;
          hide_passive = false;
          pinned = [ "Warp-taskbar" ];
        };
        workspaces = {
          show_labels = false;
        };
        clock = {
          format = "{:%I:%M %p}";
          actions = {
            left = "panel-toggle control-center";
          };
        };
      };

      bar.default = {
        font_scale = 1.1;
        position = "bottom";
        margin_ends = 0;
        radius = 0;
        background_opacity = 0.85;
        capsule_group = [ ];
        start = [
          "session"
          "workspaces"
          "wallpaper"
        ];
        center = [ "active_window" ];
        end = [
          "tray"
          "keyboard_layout"
          "clipboard"
          "bluetooth"
          "spacer_3"
          "network"
          "spacer_3"
          "battery"
          "spacer_3"
          "clock"
        ];
      };
    };
  };
}
