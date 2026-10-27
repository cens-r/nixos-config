{ pkgs, modulePaths, ... }: {
  imports = modulePaths ../../apps [
    # Interface
    "hyprland.nix"
    "dms.nix"
    "sddm.nix"

    # Applications
    "chromium.nix"
    "ghostty.nix"
    "nemo.nix"
    
    # Media
    "vesktop.nix"
    "spotify.nix"
  ];
  
  environment = {
    sessionVariables.NIXOS_OZONE_WL = "1";
    systemPackages = with pkgs; [
      vimix-cursors
    ];
  };
}
