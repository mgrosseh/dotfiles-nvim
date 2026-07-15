local bufnr = vim.api.nvim_get_current_buf()
vim.keymap.set(
  "n", -- mode
  "<leader>a",
  function()
    vim.cmd.RustLsp('codeAction') -- supports rust-analyzer's grouping
    -- or vim.lsp.buf.codeAction() if you don't want grouping.
  end,
  { silent = true, buffer = bufnr, desc = "Run code action" }
)
vim.keymap.set(
  "n",
  "<C-.>",  -- rustaceanvim's hover actions
  function()
    vim.cmd.RustLsp({'hover', 'actions'})
  end,
  { silent = true, buffer = bufnr, desc = "rustaceanvim's hover actions" }
)
vim.keymap.set(
  'n',
  '<leader>A',
  '<Plug>RustHoverAction',
  { desc = "Rust hover action (after C-.), use with count" }
)

vim.keymap.set(
  "n",
  "<C-/>",  -- 
  function()
    vim.cmd.RustLsp({'explainError', 'cycle'}) 
  end,
  { silent = true, buffer = bufnr, desc = "explain error at cursor" }
)

vim.keymap.set(
  'n',
  '<leader>c',
  function()
    vim.cmd.RustLsp('openCargo')
  end,
  { desc = "open cargo.toml" }
)
