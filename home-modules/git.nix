{ ... }: {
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
}
