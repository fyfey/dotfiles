local ok, config = pcall(require, "nvim-treesitter.configs")
if not ok then
	print("cannot load treesitter")
	return
end

config.setup({
	ensure_installed = { "go", "typescript", "lua", "markdown", "markdown_inline", "sql" },
	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
	},
})
