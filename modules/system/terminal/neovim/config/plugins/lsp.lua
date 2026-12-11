return {
  {
    "AstroNvim/astrolsp",
    optional = true,
    
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.config = opts.config or {}
      
      do --[[ Nix ]]
        local hostname = vim.uv.os_gethostname()
        local config_dir = vim.env.NIXOS_CONFIG_DIR

        local flake = config_dir
          and string.format([[(builtins.getFlake "git+file://%s")]], config_dir)
          or [[(builtins.getFlake ("git+file://" + toString ./.))]]

        local options = string.format("%s.nixosConfigurations.%s.options", flake, hostname)

        table.insert(opts.servers, "nixd")
        opts.config.nixd = {
          settings = {
            nixd = {
              nixpkgs = { expr = "import <nixpkgs> { }" },
              options = {
                nixos = { expr = options },
                home_manager = { expr = options .. ".home-manager.users.type.getSubOptions []" }
              }
            }
          }
        }
      end

    end,
  },

  -- Disable all of the Mason plugins:
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
  { "jay-babu/mason-null-ls.nvim", optional = true, enabled = false },
  { "jay-babu/mason-nvim-dap.nvim", optional = true, enabled = false },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", optional = true, enabled = false },
}
