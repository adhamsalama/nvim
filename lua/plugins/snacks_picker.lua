---@type LazySpec
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      -- Open maximized (<A-m> toggles back). Merged into each source's layout, so presets still apply.
      layout = { fullscreen = true },
      sources = {
        -- vim.ui.select menus (code actions, etc.) stay small
        select = { layout = { fullscreen = false } },
      },
    },
  },
}
