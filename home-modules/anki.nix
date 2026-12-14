{ pkgs, ... }: {
  programs.anki = {
    enable = true;
    profiles."felo" = {
      default = true;
      sync = {
        username = "felocode@gmail.com";
        keyFile = "/home/felo/.config/.anki_sync_key";
        autoSync = true;
      };
    };
    addons = [
      pkgs.ankiAddons.anki-connect
      pkgs.ankiAddons.passfail2
      (pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
        pname = "Onigiri";
        version = "2.0.3";
        src = pkgs.fetchFromGitHub {
          owner = "thepeacemonk";
          repo = "Onigiri";
          rev = "v.${finalAttrs.version}-Bento";
          hash = "sha256-aSH1tJm+4cJ7/yItNk7cXhZvFRWx/yqCOImRFk6BjIA=";
        };
        sourceRoot = finalAttrs.src.name;
      }))
      # (pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
      #   pname = "HyperTTS";
      #   version = "3.7.1";
      #   src = pkgs.fetchFromGitHub {
      #     owner = "Vocab-Apps";
      #     repo = "anki-hyper-tts";
      #     rev = "v${finalAttrs.version}";
      #     hash = "sha256-ApJZJzCzfoBI2buV1XbdYn+1r3A+zNwhuC8ALfFuhPU=";
      #   };
      #   sourceRoot = finalAttrs.src.name;
      # })).withConfig
      # {
      #   config = { };
      # }
    ];
  };
}
