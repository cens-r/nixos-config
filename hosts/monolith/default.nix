{ inputs, pkgs, modulePaths, ... }: {
  imports = [
    ./hardware.nix
    # TODO: Add the nixos-hardware modules
  ] ++ (modulePaths ../../modules [
    "features/desktop"
    "features/gaming"
    "apps/seanime.nix"
  ]);

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "monolith";

  # Symlink to HDD (storage):
  home = { config, ... }: let
    storage = "/mnt/storage";
    link = config.lib.file.mkOutOfStoreSymlink;
  in {
    # TODO: Ensure directories are constructed + generalize via a function
    home.file = {
      "Storage".source = link "${storage}";
      
      # Keep large directories in Storage:
      "Downloads".source = link "${storage}/Downloads";
      "Documents".source = link "${storage}/Documents";
      "Projects".source = link "${storage}/Projects";

      # Keep heavy directories in Storage:
      "Pictures".source = link "${storage}/Pictures";
      "Videos".source = link "${storage}/Videos";
    };
  };
}
