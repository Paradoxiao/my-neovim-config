local function opt()
  local M = {}
  if vim.system({ "curl", "-s", "http://localhost:11434" }):wait().code == 0 then
    M.sources = {
      default = { "minuet" },
      providers = {
        minuet = {
          name = "minuet",
          module = "minuet.blink",
          score_offset = 100,
          async = true,
        },
      },
    }
  end
  return M
end

---@module "lazy"
---@type LazySpec
return {
  {
    "milanglacier/minuet-ai.nvim",
    opts = {
      provider = "openai_fim_compatible",
      n_completions = 1,
      context_window = 512,
      -- after_cursor_filter_length = 0,
      -- before_cursor_filter_length = 0,
      provider_options = {
        openai_fim_compatible = {
          api_key = "TERM",
          name = "Ollama",
          end_point = "http://localhost:11434/v1/completions",
          -- model = "qwen2.5-coder:7b",
          model = "deepseek-coder-v2",
          optional = {
            max_tokens = 128,
            top_p = 0.8,
          },
        },
      },
    },
  },
  {
    "saghen/blink.cmp",
    dependencies = { "milanglacier/minuet-ai.nvim" },
    opts = opt(),
    -- opts = function(_, opts)
    --   opts.sources.providers.minuet = {
    --     name = "minuet",
    --     module = "minuet.blink",
    --     score_offset = 100,
    --     async = true,
    --   }
    --   if vim.system({ "curl", "-s", "http://localhost:11434" }):wait().code == 0 then
    --     vim.list_extend(opts.sources.default, { "minuet" })
    --   end
    -- end,
  },
}
