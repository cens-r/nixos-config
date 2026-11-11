{ inputs, pkgs, modulePaths, ... }: {
  imports = [
    ./hardware.nix
    # TODO: Add the nixos-hardware modules
  ] ++ (modulePaths ../../modules [
    "features/desktop"
  ]);

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "monolith";

  # Symlink to HDD (storage):
  home = { config, ... }: {
    file."Storage".source = config.lib.file.mkOutOfStoreSymlink "/mnt/storage";
  };
}
