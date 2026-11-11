{ pkgs, modulePaths, ... }: {
  imports = [
    ./hyprland
    ./dms
    ./sddm.nix
  ] ++ (modulePaths ../../apps [
    "chromium"
    "ghostty.nix"
    "nemo.nix"
    "vesktop.nix"
    "spotify.nix"
    "mpv.nix"
  ]);
  
  environment = {
    systemPackages = with pkgs; [
      vimix-cursors
      dex # Used to launch .desktop files
    ];
  };
}
