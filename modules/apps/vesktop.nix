{ inputs, config, ... }: {
  imports = [ inputs.nixcord.nixosModules.nixcord ];

  programs.nixcord = {
    enable = true;
    user = config.user.name;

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
}
