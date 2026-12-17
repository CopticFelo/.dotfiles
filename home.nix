{
  config,
  pkgs,
  inputs,
  ...
}:
let
  armsx2 = pkgs.callPackage ./pkgs/armsx2 { };
in
{
  imports = [
    ./home-modules/librewolf.nix
    ./home-modules/vicinae.nix
    ./home-modules/noctalia.nix
    ./home-modules/easyeffects.nix
    ./home-modules/zsh.nix
    ./home-modules/git.nix
    ./home-modules/ghostty.nix
    ./home-modules/luciole.nix
    ./home-modules/anki.nix
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default
  ];
  home.stateVersion = "26.11";
  home.username = "felo";
  home.homeDirectory = "/home/felo";

  home.packages = with pkgs; [
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    pkgconf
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
    armsx2
    dolphin-emu
    losange
    basedpyright
    loupe
    fractal
  ];

  services.kdeconnect = {
    enable = true;
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "breeze";
      package = pkgs.kdePackages.breeze-icons;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "adwaita-dark";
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

  xdg.dataFile."luciole/scripts/Send via KDE Connect" =
    let
      script = pkgs.writeShellScript "share-via-kdeconnect" ''
        DEVICE=$(kdeconnect-cli --list-available --name-only | noctalia dmenu -p "Send to device...")
        [ -z "$DEVICE" ] && exit 0  # Exit if cancelled

        for file in "$@"; do
          kdeconnect-cli --name "$DEVICE" --share "$file"
        done
      '';
    in
    {
      source = script;
      executable = true;
    };

  xdg.configFile."wallpapers" = {
    source = config.lib.file.mkOutOfStoreSymlink "/home/felo/.nix/configs/wallpapers";
    recursive = true;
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
