{ inputs, pkgs, modulePaths, ... }: {
  imports = [
    ./hardware.nix
    inputs.nixos-hardware.nixosModules.lenovo-thinkpad-p14s-intel-gen3
  ] ++ (modulePaths ../../modules [
    "features/desktop"
  ]);

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "obelisk";

  services.upower = {
    enable = true;
  };
}
