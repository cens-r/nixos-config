{ inputs, pkgs, ... }: {
  imports = [
    inputs.dms-plugin-registry.nixosModules.default
    inputs.dux-calendar.nixosModules.default
  ];

  programs.dux-shell = {
    enable = true;

    plugins = {
      calculator.enable = true;
      dankscale.enable = true;
      nixPackageRunner.enable = true;
      webSearch.enable = true;
    };

    systemd = {
      enable = true;
      restartIfChanged = true;
    };
  };

  programs.dux-search.enable = true; # File Search
  programs.dank-calendar = { # NOTE: This will probably be changed to `dux-calendar` at some point
    enable = true;
    systemd.enable = true;
  }; # Calendar

  environment.systemPackages = with pkgs; [
    wtype # Used for Clipboard History
  ];
}
