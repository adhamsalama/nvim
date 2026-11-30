-- lima.nvim: Lima VM dashboard, shells and actions.
return {
  {
    "adhamsalama/lima.nvim",
    cmd = "Lima",
    keys = {
      { "<leader>tL", "<Cmd>Lima toggle<CR>", desc = "Toggle Lima dashboard" },
      { "<leader>tM", "<Cmd>Lima shell<CR>", desc = "Lima shell" },
    },
    opts = {},
  },
}
