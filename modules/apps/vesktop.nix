{ inputs, config, ... }: {
  home = {
    imports = [ inputs.nixcord.homeModules.nixcord ];

    programs.nixcord = {
      enable = true;

      discord.enable = false;

      vesktop.enable = true;
      vesktopConfig = {
        webRTCIPHandlingPolicy = "default_public_and_private_interfaces";
      };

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
