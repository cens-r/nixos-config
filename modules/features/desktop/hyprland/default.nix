{ inputs, pkgs, ... }: {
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

    plugins = names: builtins.foldl' (
      acc: name: acc // {
        "hypr/plugins/${name}".source = inputs.${name};
      }
    ) {} names;
  in {
    xdg.configFile = (plugins [
      "split-monitor-workspaces"
    ]) // {
      # .config/hypr
      "hypr/hyprland.lua".source = link "${src}/hyprland.lua";
      "hypr/utility.lua".source = link "${src}/utility.lua";

      # .config/hypr/plugins
      "hypr/plugins/init.lua".text = '' 
        local MAIN_MOD = "SUPER"
        
        local MONITOR_COUNT = #(hl.get_monitors())
        local WORKSPACE_COUNT = 9

        package.path = package.path
          .. ";${config.xdg.configHome}/hypr/?.lua"
          .. ";${config.xdg.configHome}/hypr/?/init.lua"

        local util = require("utility")

        local smw = require("plugins.split-monitor-workspaces")
        smw.setup({
          workspace_count = WORKSPACE_COUNT,
          keep_focused = true,
        })

        for m = 0, MONITOR_COUNT - 1 do
          for w = 1, WORKSPACE_COUNT do
            local index = (m * WORKSPACE_COUNT) + w
            hl.dispatch(hl.dsp.workspace.rename({
              workspace = tostring(index),
              name = string.format("%d:%d", w, index)
            }))
          end
        end

        for i = 1, WORKSPACE_COUNT do
          local n = tostring(i)

          util.rebind(MAIN_MOD .. " + " .. n, smw.workspace(n))
          util.rebind(MAIN_MOD .. " + SHIFT + " .. n, smw.move_to_workspace(n))
        end

        util.rebind(MAIN_MOD .. " + mouse_down", smw.cycle_workspaces("next"))
        util.rebind(MAIN_MOD .. " + mouse_up", smw.cycle_workspaces("prev"))
      '';
    };
  };
}
