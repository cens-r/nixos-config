{ config, ... }: {
  home.programs.ghostty = {
    enable = true;

    enableZshIntegration = true;
    settings = {
      
      font-family = config.font;
    };
  };
}
