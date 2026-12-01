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
      wl-clipboard
    ];
  };

  services = {
    gnome.gnome-keyring.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
    config.common = {
      "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
    };
  };
}
