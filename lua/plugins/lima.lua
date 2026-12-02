-- lima.nvim: Lima VM dashboard, shells and actions.
return {
  {
    "adhamsalama/lima.nvim",
    cmd = "Lima",
    keys = {
      { "<leader>tL", "<Cmd>Lima toggle<CR>", desc = "Toggle Lima dashboard" },
      { "<leader>tM", "<Cmd>Lima shell<CR>", desc = "Lima shell" },
    },
    opts = {
      dashboard = { layout = "tab" },
      terminal = { layout = "tab" },
    },
    config = function(_, opts)
      require("lima").setup(opts)
      -- name the tabs it opens (dashboard and terminals), like the GitGraph and Claude tabs
      local terminal = require "lima.terminal"
      local open_window = terminal.open_window
      terminal.open_window = function(layout, ...)
        local win, buf = open_window(layout, ...)
        if layout == "tab" then
          vim.t.name = "Lima"
          vim.cmd.redrawtabline()
        end
        return win, buf
      end
    end,
  },
}
