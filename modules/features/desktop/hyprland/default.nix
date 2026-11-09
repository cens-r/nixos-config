{ pkgs, ... }: {
  environment.sessionVariables.NIXOS_OZONE_WL = "1"; # Force Wayland over X11

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
    ];
  };

  home = { config, ... }: let
    src = "${config.my.nixos}/modules/features/desktop/hyprland/config";
    link = config.lib.file.mkOutOfStoreSymlink;
  in {
    xdg.configFile."hypr/hyprland.lua".source = link "${src}/hyprland.lua";
  };
}
