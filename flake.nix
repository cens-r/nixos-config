{
  description = "The connective tissue of my NixOS system.";

  inputs = {
    # Nix:
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable"; 
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/default";

    # Security:
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Hyprland:
    split-monitor-workspaces = {
      url = "github:zjeffer/split-monitor-workspaces";
      flake = false;
    };

    # Dank Material Shell:
    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dux-calendar = {
      url = "github:duxlabs-dev/dux-calendar";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };
 
    # Terminal:
    lazyvim = {
      # Pinned until fix: https://github.com/pfassina/lazyvim-nix/issues/117
      url = "github:pfassina/lazyvim-nix/2189337";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Applications:
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    }; 
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    obsidian-extensions = {
      url = "github:karaolidis/nix-obsidian-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, systems, nixpkgs, home-manager, ... }@inputs: let
    modulePaths = dir: map (name: dir + "/${name}");
    sharedModules = [
      home-manager.nixosModules.default
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
        };
      }
      ./modules/system
    ];
    forEachSystem = nixpkgs.lib.genAttrs (import systems);
  in {
    checks = forEachSystem (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      pre-commit-check = inputs.git-hooks.lib.${system}.run {
        src = ./.;
        hooks.gitleaks-dir = {
          enable = true;
          name = "gitleaks (dir)";
          entry = "${pkgs.gitleaks}/bin/gitleaks dir . --redact --no-banner -v";
          language = "system";
          pass_filenames = false;
        };
      };
    });

    devShells = forEachSystem (system: {
      default = let
        pkgs = nixpkgs.legacyPackages.${system};
        commit-hooks = inputs.git-hooks.lib.${system}.run {
          src = ./.;
          hooks.gitleaks-staged = {
            enable = true;
            name = "gitleaks (staged)";
            entry = "${pkgs.gitleaks}/bin/gitleaks git --staged --redact --no-banner -v";
            language = "system";
            pass_filenames = false;
          };
        };
      in pkgs.mkShell {
        inherit (commit-hooks) shellHook;
        buildInputs = commit-hooks.enabledPackages;
      };
    });

    nixosModules = {
      shared = { imports = sharedModules; };
    };

    nixosConfigurations = {
      obelisk = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs modulePaths; };
        modules = sharedModules ++ [ ./hosts/obelisk ];
      };

      monolith = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs modulePaths; };
        modules = sharedModules ++ [ ./hosts/monolith ];
      };
    };
  };
}
