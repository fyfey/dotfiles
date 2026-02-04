require("stuart.core.options")
require("stuart.core.colorscheme")
require("stuart.core.keymaps")
require("stuart.config.lazy")
require("stuart.config.lsp")
-- require("stuart.plugins.comment")
require("stuart.plugins.conform")
require("stuart.plugins.telescope")
require("stuart.plugins.lsp-signature")
-- require("stuart.plugins.lualine")
-- require("stuart.plugins.luasnip")
-- require("stuart.plugins.nvim-tree")
-- require("stuart.plugins.nvim-cmp")
-- require("stuart.plugins.treesitter")
-- require("stuart.plugins.lsp.mason")
-- require("stuart.plugins.lsp.lspsaga")
-- require("stuart.plugins.lsp.lspconfig")
-- require("stuart.plugins.lsp.null-ls")
require("stuart.plugins.oil")
-- require("stuart.plugins.go-nvim")

vim.diagnostic.config({
    float = {
        border = "rounded",  -- Options: "single", "double", "rounded", "solid", "shadow"
        source = "always",   -- Shows the name of the language server (e.g., ts_ls)
        header = "",         -- Removes the "Diagnostics:" header text
        prefix = "",         -- Removes the prefix (e.g., "1. ")
        focusable = true,    -- Allows you to Tab into the window
    },
})

-- vim.keymap.set('n', ']d', function()
--   vim.diagnostic.jump({ count = 1, float = true })
-- end, { desc = 'Next diagnostic' })
--
-- -- Previous diagnostic
-- vim.keymap.set('n', '[d', function()
--   vim.diagnostic.jump({ count = -1, float = true })
-- end, { desc = 'Previous diagnostic' })


vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('my.lsp', {}),
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method('textDocument/implementation') then
      -- Create a keymap for vim.lsp.buf.implementation ...
    end

    -- Enable auto-completion. Note: Use CTRL-Y to select an item. |complete_CTRL-Y|
    if client:supports_method('textDocument/completion') then
      -- Optional: trigger autocompletion on EVERY keypress. May be slow!
      -- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
      -- client.server_capabilities.completionProvider.triggerCharacters = chars

      vim.lsp.completion.enable(true, client.id, args.buf, {autotrigger = true})
    end

    -- Auto-format ("lint") on save.
    -- Usually not needed if server supports "textDocument/willSaveWaitUntil".
    if not client:supports_method('textDocument/willSaveWaitUntil')
        and client:supports_method('textDocument/formatting') then
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('my.lsp', {clear=false}),
        buffer = args.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 1000 })
        end,
      })
    end
  end,
})
