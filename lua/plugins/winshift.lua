-- Rearrange splits: <C-w>m enters move mode (h/j/k/l move the window, H/J/K/L to the far edge, <Esc> to finish),
-- <C-w>X swaps the current window with one picked by letter.

---@type LazySpec
return {
  "sindrets/winshift.nvim",
  cmd = "WinShift",
  keys = {
    { "<C-w>m", "<Cmd>WinShift<CR>", desc = "Move window (WinShift)" },
    { "<C-w>X", "<Cmd>WinShift swap<CR>", desc = "Swap window (WinShift)" },
  },
  opts = {
    -- Moves go through temporary splits of the moving window, which copy its move-mode options. Neovim remembers a
    -- closed window's options for its buffer and gives them to the next window that opens the buffer, so these
    -- (nowrap, nocursorline, ...) would leak into later windows. Don't change them while moving.
    -- FIXME: upstream bug in winshift.nvim (its temporary splits should reset the move-mode options before closing,
    -- see :h local-options); file an issue and drop this and the BufWinEnter autocmd below once it's fixed.
    moving_win_options = {},
  },
  config = function(_, opts)
    require("winshift").setup(opts)
    -- Same leak for the red move-mode highlight: strip it from any window that later opens the buffer. Move mode
    -- suppresses window events, so this never fires on the window being moved.
    vim.api.nvim_create_autocmd("BufWinEnter", {
      group = vim.api.nvim_create_augroup("WinShiftHighlightLeak", { clear = true }),
      callback = function()
        local winhl = vim.wo.winhighlight
        if not winhl:find("WinShift", 1, true) then return end
        local kept = vim.tbl_filter(
          function(entry) return not entry:find(":WinShift", 1, true) end,
          vim.split(winhl, ",", { plain = true })
        )
        vim.wo.winhighlight = table.concat(kept, ",")
      end,
      desc = "Drop WinShift's move-mode highlight that Neovim carried over from a closed temporary window",
    })
  end,
}
