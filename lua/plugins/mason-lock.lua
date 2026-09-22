return {
  "zapling/mason-lock.nvim",
  dependencies = { "mason-org/mason.nvim" },
  opts = {
    -- Stores the lockfile directly in your nvim config directory
    lockfile_path = vim.fn.stdpath("config") .. "/mason-lock.json", 
  },
}
