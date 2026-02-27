vim.g.mapleader = ","

local keymap = vim.keymap

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>")

-- delete single character without copying into register
keymap.set("n", "x", '"_x')

------------------
-- Plugin bindings
-- ---------------

-- nvim-tree
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>") -- toggle file explorer

-- telescope
-- keymap.set("n", "<leader>p", "<cmd>Telescope find_files<cr>") -- find files within current working directory, respects .gitignore
keymap.set("n", "<leader>t", "<cmd>Telescope find_files<cr>") -- find files within current working directory, respects .gitignore
keymap.set("n", "<leader><tab>", "<cmd>Telescope buffers<cr>") -- list buffers
keymap.set("n", "<leader>f", "<cmd>Telescope live_grep<cr>")

-- clipboard
keymap.set("n", "<leader>p", "<cmd>r !pbpaste<CR>")
-- keymap.set("v", "<leader>y", '<cmd>w !pbcopy<CR><CR>:echo "Copied to clipboard!"<cr>')
keymap.set("v", "<leader>y", '"+y')

keymap.set("v", ">", ">gv", { noremap = true })
keymap.set("v", "<", "<gv", { noremap = true })

-- keymap.set("i", "<C-Space>", "<C-x><C-o>")
-- keymap.set("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>") -- see available code actions

vim.keymap.set({ "n", "x" }, "<leader>ca", function()
	require("tiny-code-action").code_action()
end, { noremap = true, silent = true })
-- keymap.set("n", "gd", "<cmd>LspTypescriptGoToSourceDefinition<CR>");

local function filter(arr, fn)
	if type(arr) ~= "table" then
		return arr
	end

	local filtered = {}
	for k, v in pairs(arr) do
		if fn(v, k, arr) then
			table.insert(filtered, v)
		end
	end

	return filtered
end

local function filterReactDTS(value)
	return string.match(value.filename, "react/index.d.ts") == nil
end

local function on_list(options)
	local items = options.items
	if #items > 1 then
		items = filter(items, filterReactDTS)
	end

	vim.fn.setqflist({}, " ", { title = options.title, items = items, context = options.context })
	vim.api.nvim_command("cfirst") -- or maybe you want 'copen' instead of 'cfirst'
end
local opts = { noremap = true, silent = true }

keymap.set("n", "gd", function()
    vim.lsp.buf.definition({ on_list = on_list })
end, opts) -- see definition and make edits in window
