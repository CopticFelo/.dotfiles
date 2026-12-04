{
  config,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default
  ];
  home.stateVersion = "26.11";
  home.username = "felo";
  home.homeDirectory = "/home/felo";

  home.packages = with pkgs; [
    # rustc
    # cargo
    # rustfmt
    # clippy
    # rust-analyzer
    localsend
    nixd
    nixfmt
    btop
    supertuxkart
    flat-remix-icon-theme
    lazygit
    transmission_4-gtk
    vesktop
    ani-cli
    ani-skip
    mpv
    fastfetch
    clang
    clang-tools
    drawy
    nirius
    quick-lookup
    kdePackages.okular
  ];

  services.kdeconnect = {
    enable = true;
  };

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

  gtk = {
    enable = true;
    iconTheme = {
      name = "Flat-Remix-Orange-Dark";
      package = pkgs.flat-remix-icon-theme;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "adwaita-dark";
  };

  programs.zsh = {
    initContent = pkgs.lib.mkOrder 1500 "fastfetch --config examples/16";
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      nv = "nvim";
      ls = "ls -la";
      clr = "clear";
    };
  };

  programs.librewolf = {
    enable = true;
    profiles.default = {
      id = 0;
      isDefault = true;
      settings = {
        "webgl.disabled" = false;
        "privacy.clearOnShutdown.history" = false;
        "privacy.clearOnShutdown.cookies" = false;
        "network.cookie.lifetimePolicy" = 0;
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.ctrlTab.sortByRecentlyUsed" = true;
        "sidebar.revamp" = false;
      };
      userChrome = ''
        #TabsToolbar {
          visibility: collapse !important;
        }
        #sidebar-header {
          display: none !important;
        }
      '';
      search = {
        force = true;
        default = "Google";
        engines = {
          "Google" = {
            urls = [ { template = "https://www.google.com/search?q={searchTerms}"; } ];
            icon = "https://www.google.com/favicon.ico";
            definedAliases = [ "@g" ];
          };
        };
      };
    };
    policies = {
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
        };
        "{3c078156-979c-498b-8990-85f7987dd929}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/sidebery/latest.xpi";
          installation_mode = "force_installed";
        };
        "addon@darkreader.org" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
          installation_mode = "force_installed";
        };
        "{9b84b6b4-07c4-4b4b-ba21-394d86f6e9ee}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/black21/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };
  };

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

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        show_hidden = true;
      };
    };
  };

  programs.git = {
    enable = true;
    settings = {
      core = {
        editor = "nvim";
      };
      user = {
        name = "Copticfelo";
        email = "68559765+CopticFelo@users.noreply.github.com";
      };
    };
  };

  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "AurulentSansM Nerd Font";
      font-size = 15;
      background-opacity = 0.9;
      theme = "Adventure";
      window-decoration = "none";
      macos-titlebar-style = "tabs";
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
        "gtk"
      ];
    };
  };

  xdg.configFile."nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/felo/.nix/configs/nvim";
    recursive = true;
  };

  xdg.configFile."niri" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/felo/.nix/configs/niri";
    recursive = true;
  };
}
