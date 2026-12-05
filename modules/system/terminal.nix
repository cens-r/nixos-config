{ inputs, config, lib, pkgs, ... }: {
  home.imports = [ inputs.lazyvim.homeManagerModules.default ];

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

  home.programs.lazyvim = {
    enable = true;
  };

  home.programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "zsh-history-substring-search";
        src = "${pkgs.zsh-history-substring-search}/share/zsh/plugins/zsh-history-substring-search";
      }
    ];

    initContent = ''
      # History fuzzy-find:
      bindkey "''${terminfo[kcuu1]}" history-substring-search-up
      bindkey "''${terminfo[kcud1]}" history-substring-search-down
    
      # Standard word jumps:
      bindkey '^[[1;5C' forward-word
      bindkey '^[[1;5D' backward-word
    '';

    completionInit = ''
      autoload -Uz compinit
      if [[ -n ''${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
        compinit -u
      else
        compinit -C
      fi
    '';

    shellAliases = {
      ls = "eza -lh --group-directories-first --icons=auto";
      lt = "eza --tree --level=2 --long --icons --git";
      la = "ls -a";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
    };
    siteFunctions = {
      n = ''
        if [ "$#" -eq 0 ]; then
          command nvim .
        else
          command nvim "$@"
        fi
      '';
      open = if config.system.isWSL
        then ''wsl-open "$@" >/dev/null 2>&1 &!''
        else ''xdg-open "$@" >/dev/null 2>&1 &!'';
    }; 
  };
  
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
  };
  users.users.${config.user.name}.shell = pkgs.zsh;

  home.programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;
    useTheme = "catppuccin_frappe";
  };
}
