{ ... }: {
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
}
