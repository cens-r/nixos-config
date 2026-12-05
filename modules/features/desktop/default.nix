{ pkgs, modulePaths, ... }: {
  imports = [
    ./hyprland
    ./dms
    ./sddm.nix
  ] ++ (modulePaths ../../apps [
    "ghostty.nix"
    "mpv.nix"
    "nemo.nix"
    
    "chromium"
    "vesktop.nix"
    "spotify.nix"
  ]);
  
  environment.systemPackages = with pkgs; [
    vimix-cursors
    dex # Used to launch .desktop files
    wl-clipboard
  ];

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
    config.common = {
      "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
    };
  };

  # Enable Bluetooth:
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Enable Sound:
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  }; 

  # Setup core services:
  services = {
    udisks2.enable = true;
    gnome.gnome-keyring.enable = true;
  };
}
