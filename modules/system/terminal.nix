{ pkgs, lib, ... }: {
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

  programs.zoxide = {
    enable = true;
    flags = [
      "--cmd"
      "cd"
    ];
  };

  programs.zsh = {
    enable = true;
    shellAliases = {
      ls = "eza -lh --group-directories-first --icons=auto";
      lt = "eza --tree --level=2 --long --icons --git";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
    };
    interactiveShellInit = ''
      if [[ -n "$GHOSTTY_RESOURCES_DIR" &&
            -r "$GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration" ]]; then
        source "$GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration"
      fi

      open() {
        xdg-open "$@" >/dev/null 2>&1 &
      }
    '';
  }; 
}
