---@module "lazy"
---@type LazySpec
return {
  { "nvim-mini/mini.pairs", enabled = false },
  {
    "altermo/ultimate-autopair.nvim",
    event = { "InsertEnter", "CmdlineEnter" },
    branch = "v0.6",
    opts = {
      fastwarp = { enable = false },
      tabout = { enable = true, map = "<A-l>", cmap = "<A-l>", hopout = true },
    },
  },
}
