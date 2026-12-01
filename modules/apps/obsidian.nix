{ lib, inputs, pkgs, ... }: {
  nixpkgs.overlays = [ inputs.obsidian-extensions.overlays.default ];

  home.programs.obsidian = {
    enable = true;
    defaultSettings = {
      communityPlugins = with pkgs.obsidianPlugins; [
        dataview
        obsidian-git
        obsidian-importer
        various-complements
      ];
      themes = with pkgs.obsidianThemes; [ minimal ];
    };
  };
}
