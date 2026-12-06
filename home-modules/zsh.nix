{ pkgs, ... }: {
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
}
