if true then return {} end --> Temporarily disable theme!
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.colorscheme.mellifluous-nvim" },
  
  {
    "AstroNvim/astroui",
    opts = { colorscheme = "mellifluous" }
  }
}
