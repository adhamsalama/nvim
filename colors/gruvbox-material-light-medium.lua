-- gruvbox-material, light background, medium contrast (picker entry; the theme itself is one colorscheme)
vim.g.gruvbox_material_background = "medium"
vim.g.colors_name = nil -- so setting 'background' doesn't reload the current theme first
vim.o.background = "light"
require("lazy").load({ plugins = { "gruvbox-material" } }) -- lazy-loaded: put it on the runtimepath
vim.cmd.runtime("colors/gruvbox-material.vim") -- :colorscheme is a no-op inside a colors file
