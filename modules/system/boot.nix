{ lib, config, ... }: {
  config = lib.mkIf (!config.system.isWSL) {
    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };
}
