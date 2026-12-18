{ inputs, pkgs, ... }:
{
  imports = [
    inputs.nixos-apple-silicon.nixosModules.default
    # Run `sudo nixos-generate-config --show-hardware-config | tee hardware-configuration.nix`
    # and uncomment this line.
    ./hardware-configuration.nix
  ];

  nix.settings = {
    extra-substituters = [ "https://vicinae.cachix.org" ];
    extra-trusted-public-keys = [ "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc=" ];
  };

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = false;
    plymouth = {
      enable = true;
    };
  };

  hardware = {
    bluetooth.enable = true;
    asahi = {
      enable = true;
      setupAsahiSound = true;
    };
  };

  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  nix.settings = {
    experimental-features = [
      "flakes"
      "nix-command"
    ];
  };
  networking = {
    hostName = "CORE";
    firewall = rec {
      allowedTCPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];
      allowedUDPPortRanges = allowedTCPPortRanges;
      allowedUDPPorts = [
        2757
        2759
      ];
    };
    networkmanager.enable = true;
    networkmanager.wifi.backend = "iwd";
    wireless.iwd = {
      enable = true;
      settings.General.EnableNetworkConfiguration = true;
    };
  };

  time.timeZone = "Africa/Cairo";

  users.defaultUserShell = pkgs.zsh;

  environment.etc."ly/animation.dur".source = ./configs/wallpapers/blackhole-smooth-240x67.dur.dur;

  services.displayManager.ly = {
    enable = true;
    settings = {
      animation = "dur_file";
      dur_file_path = "/etc/ly/animation.dur";
      full_color = true;
    };
  };
  services.timesyncd.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.upower.enable = true;
  services.gnome.sushi.enable = true;
  services.cloudflare-warp.enable = true;

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    asahi-bless
    git
    gcc
    file
    man-pages
    man-pages-posix
    tree
    unzip
    zip
    p7zip
    ghostty
    librewolf
    restic
    brightnessctl
    fzf
    cloudflare-warp
    python3
    xwayland-satellite
    glib
    durdraw
    gnumake
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.arimo
    nerd-fonts.fira-mono
    nerd-fonts.aurulent-sans-mono
    noto-fonts
    noto-fonts-cjk-sans
  ];

  documentation.dev.enable = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    sdl2-compat
    faudio
    openal
    icu
  ];

  programs.zsh.enable = true;

  programs.fuse.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  programs.noctalia.systemd.enable = true;
  programs.niri = {
    enable = true;
    package = (
      pkgs.niri.overrideAttrs (
        finalAttrs: previousAttrs: {
          src = pkgs.fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "1c42182a3e4bc9718dfbd7075c3a18247b14f07c";
            hash = "sha256-l4Nxd2iXhbpQkBG86RzsVwpefp41x8b6rQxfnDNKoec=";
          };
          cargoHash = "sha256-Uh/PTKrhXKZRzHbTQ3mDL+Uh3T2Gg0P8iMlzvzIfpx8=";
        }
      )
    );
  };

  users.mutableUsers = true;

  # REMEMBER TO USE "passwd" AFTER ENABLING THIS TO NOT GET LOCKED OUT
  users.users.felo = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  system.stateVersion = "26.11";
}
