{ config, lib, pkgs, ... }: {
  imports = [
    ./zsh.nix
    ./neovim
  ];

  environment.systemPackages = with pkgs; [
    jq
    fzf
    btop
    tmux
    fastfetch

    git
    zip unzip

    # Replacements:
    fd # find
    bat # cat
    eza # ls
    ripgrep ripgrep-all # grep
  ] ++ lib.optionals (config.system.isWSL) [ wsl-open ];

  home.programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };

  home.programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [
      "--cmd cd"
    ];
  };
}
