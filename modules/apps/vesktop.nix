{ inputs, config, ... }: {
  home = {
    imports = [ inputs.nixcord.homeModules.nixcord ];

    programs.nixcord = {
      enable = true;

      discord.vencord.enable = true;

      discord.enable = false;
      vesktop.enable = true;

      config.plugins = {
        crashHandler.enable = true;
        messageLogger = {
          enable = true;
          collapseDeleted = true;
          ignoreSelf = true;
          inlineEdits = false;
        };
        webKeybinds = {
          enable = true;
          overrideCommonKeybinds = true;
        };
        webScreenShareFixes.enable = true;
      };
    };
  };
}
