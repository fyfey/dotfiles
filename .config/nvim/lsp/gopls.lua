local util_status, util = pcall(require, "lspconfig/util")
if not util_status then
	return
end

return {
	cmd = { "gopls", "serve" },
	filetypes = { "go", "gomod" },
	root_dir = util.root_pattern("go.work", "go.mod", ".git"),
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
			},
			staticcheck = true,
		},
	},
    on_attach = on_attach,
}
