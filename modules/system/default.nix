{ pkgs, ... }: {
  imports = [
    ./boot.nix
    ./nix.nix
    ./home.nix
    ./users.nix
    ./terminal.nix
    ./networking.nix
    ./fonts.nix
  ]; 

  # Configure locale:
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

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
  };
}
