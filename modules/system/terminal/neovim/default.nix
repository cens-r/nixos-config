{ inputs, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # Dependencies:
    neovim
    gcc
    tree-sitter

    # Plugins:
    nixd
  ];

  home = { config, lib, ... }: let
    src = "${config.my.nixos}/modules/system/terminal/neovim/config";
    dest = "${config.xdg.configHome}/nvim";

    link = config.lib.file.mkOutOfStoreSymlink;
    entryBetween = lib.hm.dag.entryBetween;
  in {
    xdg.configFile = {
      "nvim/lazy-lock.json" = {
        source = link "${src}/lazy-lock.json";
	      force = true;
      };
      "nvim/lua/plugins/nixos.lua" = {
        source = link "${src}/nixos.lua";
        force = true;
      };
      "nvim/lua/plugins/nixos-plugins" = {
        source = link "${src}/plugins";
	      force = true;
      };
    };

    home.activation.astrovim-template = entryBetween [ "linkGeneration" ] [ "writeBoundary" ] ''
      if [ -z "$DRY_RUN_CMD" ]; then
        mkdir -p "${dest}/lua/plugins"
	      cp -r --no-preserve=mode,ownership "${inputs.astronvim-template}/." "${dest}/"
	      rm -rf "${dest}/.git"
	      chmod -R u+rwX "${dest}"
      else
        echo "DRY RUN: astrovim-template --[ sync ]--> ${dest}"
      fi
    '';
  };
}
