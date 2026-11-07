{ pkgs, modulePaths, ... }: {
  imports = [
    ./hyprland.nix
    ./dms.nix
    ./sddm.nix
  ] ++ (modulePaths ../../apps [
    "chromium"
    "ghostty.nix"
    "nemo.nix"
    "vesktop.nix"
    "spotify.nix"
  ]);
  
  environment = {
    sessionVariables.NIXOS_OZONE_WL = "1";
    systemPackages = with pkgs; [
      vimix-cursors
      dex # Used to launch .desktop files
    ];
  };
}
