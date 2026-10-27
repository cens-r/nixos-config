{ config, lib, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # Apps
    git
    neovim

    # Utility
    jq
    fzf
    btop
    tmux
    unzip

    # Replacements
    fd # find
    bat # cat
    eza # ls
    ripgrep ripgrep-all # grep
  ];

  home.programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [
      "--cmd cd"
    ];
  };

  home.programs.zsh = {
    enable = true;
    shellAliases = {
      ls = "eza -lh --group-directories-first --icons=auto";
      lt = "eza --tree --level=2 --long --icons --git";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
    };
    siteFunctions = {
      open = "xdg-open \"$@\" >/dev/null 2>&1 &";
    };

    oh-my-zsh = {
      enable = true;
    };
  };
  
  programs.zsh.enable = true;
  users.users.${config.user.name}.shell = pkgs.zsh;

  home.programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;
    useTheme = "catppuccin_frappe";
  };
}
