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

    # Tooling:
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

    # Neovim:
    astronvim-template = {
      url = "github:AstroNvim/template";
      flake = false;
    };
 
    # Applications:
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    }; 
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

    mkHooks = mkHookSet: forEachSystem (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in inputs.git-hooks.lib.${system}.run {
      src = ./.;
      hooks = mkHookSet pkgs;
    });

    hooks = {
      pre-commit = mkHooks (pkgs: {
        gitleaks-dir = {
          name = "gitleaks (dir)";
          language = "system";
          entry = "${pkgs.gitleaks}/bin/gitleaks dir . --redact --no-banner -v";

          enable = true;
          pass_filenames = false;
        };
      });
      on-commit = mkHooks (pkgs: {
        gitleaks-staged = {
          name = "gitleaks (staged)";
          language = "system";
          entry = "${pkgs.gitleaks}/bin/gitleaks git --staged --redact --no-banner -v";

          enable = true;
          pass_filenames = false;
        };
      });
    };
  in {
    # Run repository hygiene checks using `nix flake check`:
    checks = forEachSystem (system: {
      pre-commit = hooks.pre-commit.${system};
    });
    
    # Setup the environment using `nix develop`:
    devShells = forEachSystem (system: {
      default = let
        pkgs = nixpkgs.legacyPackages.${system};
        on-commit = hooks.on-commit.${system};
      in pkgs.mkShell {
        inherit (on-commit) shellHook;
        buildInputs = on-commit.enabledPackages;
      };
    });

    # Modules exposed for reuse:
    nixosModules = {
      shared = { imports = sharedModules; };
    };

    # Host configurations:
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
