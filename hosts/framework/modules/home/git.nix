{...}: {
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      init.defaultBranch = "main";

      pull = {
        rebase = true;
      };

      commit.gpgsign = true;
      gpg.format = "ssh";
      user.signingkey = "~/.ssh/id_ed25519.pub";
    };

    settings.user.name = "Anzhelina Shevchuk";
    settings.user.email = "anzhelina.shevchuk@gmail.com";
  };
}
