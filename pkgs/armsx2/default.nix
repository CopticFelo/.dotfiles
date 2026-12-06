{ pkgs, ... }:
pkgs.pcsx2.overrideAttrs (
  finalAttrs: previousAttrs: {
    pname = "armsx2";
    version = "3.0.2";
    src = pkgs.fetchFromGitHub {
      pname = "armsx2-source";
      owner = "ARMSX2";
      repo = "ARMSX2";
      tag = "${finalAttrs.version}";
      hash = "sha256-zRhbOrTmIcj3pAiptBfcv9tuBMyhbyxn4msAWkoDguY=";
    };
    patches = [
      ./remove-cubeb-vendor.patch
    ];
    postInstall = ''
      install -Dm644 $src/pcsx2-qt/resources/icons/AppIcon64.png $out/share/icons/hicolor/64x64/apps/ARMSX2.png
      install -Dm644 $src/.github/workflows/scripts/linux/armsx2-qt.desktop $out/share/applications/ARMSX2.desktop
    '';
    passthru = { };
    meta =
      let
        inherit (pkgs) lib;
      in
      {
        homepage = "https://armsx2.net";
        description = "Playstation 2 emulator for ARM64";
        longDescription = ''
          ARMSX2 is a free and open-source PlayStation 2 (PS2) emulator based on PCSX2. Its purpose is to emulate the PS2's hardware, using a combination of MIPS CPU Interpreters, Recompilers and a Virtual Machine which manages hardware states and PS2 system memory. This allows you to play PS2 games on your phone, PC, or gaming handheld, with many additional features and benefits.
        '';
        changelog = "https://github.com/ARMSX2/armsx2/releases/tag/${finalAttrs.version}";
        downloadPage = "https://armsx2.net/download";
        license = with lib.licenses; [
          gpl3Plus
          lgpl3Plus
        ];
        mainProgram = "pcsx2-qt";
        platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isLinux lib.systems.inspect.patterns.isAarch64;
      };
  }
)
