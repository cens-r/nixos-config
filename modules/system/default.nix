{ lib, config, ... }: {
  imports = [
    ./boot.nix
    ./nix.nix
    ./home.nix
    ./users.nix
    ./terminal.nix
    ./networking.nix
    ./fonts.nix
  ];

  options.system = {
    isWSL = lib.mkOption {
      description = "Whether or not this system is running on NixOS-WSL.";
      default = config.wsl.enable or false;
      type = lib.types.bool;
    };
  };

  config = {
    # Configure locale:
    time.timeZone = "America/New_York";
    i18n.defaultLocale = "en_US.UTF-8";
  };
}
