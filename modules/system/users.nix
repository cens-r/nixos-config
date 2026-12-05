{ config, lib, ... }: {
  options.user.name = lib.mkOption {
    type = lib.types.str;
    default = "censor";
    description = "Primary user's account name.";
  };

  config.users.users.${config.user.name} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]
      ++ lib.optionals (!config.system.isWSL) [ "networkmanager" ];
  };
}
