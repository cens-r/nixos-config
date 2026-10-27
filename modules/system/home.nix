{ config, lib, ... }: let
  stateVersion = (import ./version.nix).stateVersion;
in {
  options.home = lib.mkOption {
    description = "Home Manager configuration for the primary user.";
    default = { };
    type = lib.types.deferredModule;
  };

  config = {
    home-manager.users.${config.user.name} = lib.mkMerge [
      { home.stateVersion = stateVersion; }
      config.home
    ];

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
  };
}
