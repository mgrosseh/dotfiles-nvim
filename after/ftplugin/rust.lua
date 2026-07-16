local bufnr = vim.api.nvim_get_current_buf()

vim.keymap.set( "n", "<leader>cA",
  function()
    vim.cmd.RustLsp('codeAction') -- supports rust-analyzer's grouping
    -- or vim.lsp.buf.codeAction() if you don't want grouping.
  end,
  { silent = true, buffer = bufnr, desc = "Run RustLsp code action" }
)
vim.keymap.set("n", "<C-.>",  -- rustaceanvim's hover actions
  function()
    vim.cmd.RustLsp({'hover', 'actions'})
  end,
  { silent = true, buffer = bufnr, desc = "rustaceanvim's hover actions" }
)
vim.keymap.set('n', '<leader>a', '<Plug>RustHoverAction', { desc = "Rust hover action (after C-.), use with count" })

vim.keymap.set("n", "<C-/>", 
  function() vim.cmd.RustLsp({'explainError', 'cycle'}) end, 
  { silent = true, buffer = bufnr, desc = "explain error at cursor" }
)

vim.keymap.set('n', '<leader>cc', function() vim.cmd.RustLsp('openCargo') end, { desc = "open cargo.toml" })
vim.keymap.set('n', '<leader>cr', function() vim.cmd.RustLsp('runnables') end, { desc = "open run dialog" })
vim.keymap.set('n', '<leader>cd', function() vim.cmd.RustLsp('renderDiagnostic', 'current') end, { desc = "render current diagnostics" })
vim.keymap.set('n', '<leader>c?', function() vim.cmd.RustLsp('openDocs') end, { desc = "open docs for symbol under cursor" })


    
--require('which-key').add({ '<leader>cR', group = '[R]efactor / LSP' })
--vim.keymap.set('n', '<leader>cRr', vim.lsp.buf.rename, { desc = "rename symbol under cursor" })
vim.keymap.set('n', '<leader>cR', vim.lsp.buf.rename, { desc = "[R]ename symbol under cursor" })

require('which-key').add({ '<leader>cg', group = '[G]oto' })
vim.keymap.set('n', '<leader>cgD', vim.lsp.buf.definition, { desc = "goto definition" })
vim.keymap.set('n', '<leader>cgd', vim.lsp.buf.declaration, { desc = "goto declaration" })
