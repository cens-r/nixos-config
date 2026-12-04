{ pkgs, modulePaths, ... }: {
  imports = modulePaths ../../apps [
    "flatpak.nix"
  ];

  programs.steam = {
    enable = true;
  };

  services.flatpak = {
    packages = [
      "org.vinegarhq.Sober"
      "com.modrinth.ModrinthApp"
    ]; 
  };
}
