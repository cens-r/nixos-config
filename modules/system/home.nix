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
      ({ config, ... }: {
        options.my.nixos = lib.mkOption {
          description = "Absolute path of the NixOS configuration directory.";
          default = "${config.home.homeDirectory}/.nixos";
          type = lib.types.str;
        };
        config = {
          home.sessionVariables = {
            NIXOS_CONFIG_DIR = toString config.my.nixos;
          };
          home.stateVersion = stateVersion;
        };
      })
      config.home
    ];

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
  };
}
