{ inputs, config, pkgs, ... }: {
  imports = [
    inputs.dms-plugin-registry.nixosModules.default
  ];

  programs = {
    dux-shell = {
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
        target = "hyprland-session.target";
      };
    };

    # Extra components:
    dux-search.enable = true;
    dux-calendar = {
      enable = true;
      systemd.enable = true;
    };
  };

  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "hyprland";
    configHome = "/home/${config.user.name}";
  };
  security.pam.services.greetd.enableGnomeKeyring = true;

  environment.systemPackages = with pkgs; [
    wtype # Used for Clipboard History
    (pkgs.buildGoModule {
      pname = "dux-icons";
      version = "unstable";
      src = inputs.dux-icons;
      vendorHash = null;
      subPackages = [ "cmd/dux-icons" ];
    })
  ];

  home = { config, lib, ... }: let
    src = "${config.my.nixos}/modules/features/desktop";
    link = config.lib.file.mkOutOfStoreSymlink;

    wallpaper = "dms/wallpaper.png";

    session = pkgs.writeText "session.json" (
      builtins.toJSON {
        wallpaperPath = "${config.xdg.dataHome}/${wallpaper}";
        showThirdPartyPlugins = true;
        configVersion = 7;
      }
    );
  in {
    # .config/hypr/dms:
    xdg.configFile."hypr/dms".source = link "${src}/hyprland/config/dms";
    
    # .config/dms:
    xdg.configFile."dms/settings.json".source = link "${src}/dms/config/settings.json";
    home.activation.dms-plugin-settings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      d="$HOME/.config/dms"
      f="$d/plugin_settings.json"

      mkdir -p "$d" # Ensure directory exists

      # Overwrite existing plugin settings with new (writeable) file:
      $DRY_RUN_CMD rm -f "$f"
      $DRY_RUN_CMD install -Dm644 ${./config/plugin_settings.json} "$f"
    '';

    # .local/state/dms:
    home.activation.dms-session = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      f="${config.xdg.stateHome}/dms/session.json"
      if [ ! -e "$f" ]; then
        $DRY_RUN_CMD install -Dm644 "${session}" "$f"
      fi
    '';

    # .local/share/dms:
    xdg.dataFile."${wallpaper}".source = link "${src}/wallpaper.png";
  };
}
