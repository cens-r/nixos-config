let
  stateVersion = (import ./version.nix).stateVersion;
in {
  nix = {
    settings.trusted-users = [ "@wheel" ];
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    
    # Optimise garbage collection:
    settings.auto-optimise-store = true;
    optimise.automatic = true;
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    channel.enable = false; # Replaced with flakes
  };

  nixpkgs = {
    config.allowUnfree = true;
  };

  system.stateVersion = stateVersion;
}
