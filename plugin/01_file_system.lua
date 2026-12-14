vim.pack.add({
  {
    src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
    version = vim.version.range("3"),
  },
})
require("neo-tree").setup({
  enable_git_status = false,
  enable_diagnostics = false,
  filesystem = {
    use_libuv_file_watcher = false, -- Avoids heavy OS watcher setup on first open
  },
})
vim.keymap.set("n", "<leader><tab>", ":Neotree toggle<CR>")
