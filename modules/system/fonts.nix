{ lib, config, pkgs, ... }: {
  options.font = lib.mkOption {
    type = lib.types.str;
    default = "FiraCode Nerd Font";
    description = "The preferred system UI and terminal font family.";
  };

  config = lib.mkIf (!config.system.isWSL) {
    fonts.packages = with pkgs; [
      fira-code
      fira-code-symbols
    ];
  };
}
