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

  environment.systemPackages = with pkgs; [
    (makeDesktopItem {
      name = "sober";
      desktopName = "Roblox (Sober)";
      icon = ./icons/sober.svg;
      categories = [ "Game" ];
      exec = "flatpak run org.vinegarhq.Sober";
    })
    (makeDesktopItem {
      name = "modrinth";
      desktopName = "Modrinth";
      icon = ./icons/modrinth.svg;
      categories = [ "Game" ];
      # Enforce X11 because Modrinth has issues with Wayland
      exec = "flatpak run --env=GDK_BACKEND=x11 com.modrinth.ModrinthApp";
    })
  ];
}
