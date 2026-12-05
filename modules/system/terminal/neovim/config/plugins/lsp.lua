return {
  "AstroNvim/astrolsp",
  optional = true,
  
  opts = function(_, opts)
    local hostname = vim.uv.os_gethostname()
    local username = vim.env.USER or vim.fn.expand("$USER")
    
    local config_dir = vim.env.NIXOS_CONFIG_DIR
    local flake = config_dir
      and string.format([[(builtins.getFlake "git+file://%s")]], config_dir)
      or [[(builtins.getFlake ("git+file://" + toString ./.))]]

    opts.servers = opts.servers or {}
    table.insert(opts.servers, "nixd")

    opts.config = opts.config or {}
    opts.config.nixd = {
      settings = {
        nixd = {
          nixpkgs = {
            expr = "import <nixpkgs> { }",
          },
          options = {
            nixos = {
              expr = string.format("%s.nixosConfigurations.%s.options", flake, hostname),
            },
            home_manager = {
              expr = string.format("%s.nixosConfigurations.%s.options.home-manager.users.type.getSubOptions []", flake, hostname),
            },
          },
        },
      },
    }
  end,
}
