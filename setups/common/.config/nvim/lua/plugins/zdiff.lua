return {
  "martindur/zdiff.nvim",
  cmd = "Zdiff",
  keys = {
    { "<leader>zd", "<cmd>Zdiff<cr>", desc = "Zdiff (uncommitted)" },
    { "<leader>zt", "<cmd>ZdiffToggle<cr>", desc = "ZdiffToggle" },
  },
  config = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "zdiff",
      callback = function(event)
        local opts = { buffer = event.buf, silent = true }
        vim.keymap.set("n", "l", "<cmd>ZdiffOpen<cr>", opts)
      end,
    })
  end,
}
