{ inputs, pkgs, modulePaths, ... }: {
  imports = [
    ./hardware.nix
    inputs.nixos-hardware.nixosModules.lenovo-thinkpad-p14s-intel-gen3
  ] ++ (modulePaths ../../modules [
    "features/desktop"
    "apps/obsidian.nix"
  ]);

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "obelisk";

  services = {
    upower.enable = true;
  };

  environment.systemPackages = with pkgs; [
    gimp
  ];

  home.programs.obsidian = let
    src = "Documents/vaults";
  in {
    vaults = {
      Conservatory = {
        enable = true;
        target = "${src}/Conservatory";
      };
    };
  };
}
