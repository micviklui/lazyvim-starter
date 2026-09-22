-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- for a per-project .nvim.lua, eg to choose the JDK
vim.o.exrc = true

--- java frq specifics
vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    vim.opt_local.tabstop = 3      -- Visual width of a tab
    vim.opt_local.softtabstop = 3  -- Number of spaces a tab counts for while editing
    vim.opt_local.shiftwidth = 3   -- Number of spaces inserted for indentation
    vim.opt_local.expandtab = true -- Turn tabs into spaces
  end,
})

