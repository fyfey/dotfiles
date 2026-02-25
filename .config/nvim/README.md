


## LSP

LSP configurations live in `/lsp/*.lua` and returns a table with the
same config that lspconfig used.

To enable each config, it's still required to add an entry in `/lua/stuart/config/lsp.lua`

e.g:

```lua
vim.lsp.enable("gopls")
```
