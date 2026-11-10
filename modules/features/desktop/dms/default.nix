{ inputs, pkgs, ... }: {
  imports = [
    inputs.dms-plugin-registry.nixosModules.default
    inputs.dux-calendar.nixosModules.default
  ];

  programs.dux-shell = {
    enable = true;

    plugins = {
      calculator.enable = true;
      dankscale.enable = true;
      nixPackageRunner.enable = true;
      webSearch.enable = true;
    };

    systemd = {
      enable = true;
      restartIfChanged = true;
    };
  };

  programs.dux-search.enable = true;
  programs.dank-calendar = {
    # NOTE: This will probably be changed to `dux-calendar` at some point
    enable = true;
    systemd.enable = true;
  };

  environment.systemPackages = with pkgs; [
    wtype # Used for Clipboard History
  ];

  home = { config, lib, ... }: let
    src = "${config.my.nixos}/modules/features/desktop";
    link = config.lib.file.mkOutOfStoreSymlink;
  in {
    xdg.configFile."hypr/dms".source = link "${src}/hyprland/config/dms";
    
    xdg.configFile."dms/settings.json".source = link "${src}/dms/config/settings.json";
    home.activation.dms-plugin-settings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      d="$HOME/.config/dms"
      f="$d/plugin_settings.json"

      mkdir -p "$d" # Ensure directory exists

      # Overwrite existing plugin settings with new (writeable) file:
      rm -f "$f"
      install -Dm644 ${./config/plugin_settings.json} "$f"
    '';
  };
}
