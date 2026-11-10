{ inputs, pkgs, modulePaths, ... }: {
  imports = [
    # TODO: Add the nixos-hardware modules
  ] ++ (modulePaths ../../modules/ [
    "features/desktop"
    "features/gaming"
  ]);

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "monolith";
}
