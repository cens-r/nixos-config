{ pkgs, modulePaths, ... }: {
  imports = modulePaths ../../apps/ [
    "flatpak.nix"
  ];

  programs.steam = {
    enable = true;
  };

  services.flatpak = {
    packages = [ "org.vinegarhq.Sober" ];
  };

  environment.systemPackages = with pkgs; [
    modrinth-app
  ];
}
