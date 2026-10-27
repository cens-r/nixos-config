{ config, ... }: {
  home.programs.ghostty = {
    enable = true;

    enableZshIntegration = true;
    settings = {
      theme = "GitLab Dark Grey";
      font-family = config.font;
     
      window-padding-x = 8;
      window-padding-y = 8;
      window-padding-balance = true;
    };
  };
}
