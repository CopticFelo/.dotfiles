{ ... }: {
  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "AurulentSansM Nerd Font";
      font-size = 15;
      background-opacity = 0.85;
      background-blur = true;
      theme = "Adventure";
      window-decoration = "none";
      macos-titlebar-style = "tabs";
    };
  };
}
