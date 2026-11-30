---@type LazySpec
return {
  "sainnhe/gruvbox-material",
  lazy = true,
  init = function()
    -- options must be set before the colorscheme loads
    vim.g.gruvbox_material_background = "medium" -- hard | medium | soft
    vim.g.gruvbox_material_foreground = "material" -- material | mix | original
    vim.g.gruvbox_material_better_performance = 1
    vim.g.gruvbox_material_enable_italic = 1
  end,
}
