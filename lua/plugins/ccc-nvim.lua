---@module "lazy"
---@type LazySpec
return {
  "uga-rosa/ccc.nvim",
  cmd = {
    "CccHighlighterToggle",
    "CccPick",
  },
  keys = {
    {
      "<leader>zc",
      "<cmd>CccHighlighterToggle<cr>",
      desc = "Toggle Highlight",
    },
  },
  opts = {},
}
