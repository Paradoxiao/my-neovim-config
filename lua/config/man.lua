require("lazy").setup({
  spec = {
    {
      "folke/tokyonight.nvim",
      lazy = false,
      config = function()
        require("tokyonight").setup()
        require("tokyonight").load()
      end,
    },
  },
  install = { colorscheme = { "tokyonight" } },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "matchit",
        "matchparen",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
