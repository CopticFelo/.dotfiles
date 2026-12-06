{ ... }: {
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        show_hidden = true;
      };
    };
  };
}
