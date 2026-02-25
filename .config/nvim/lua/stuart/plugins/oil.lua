local ok, oil = pcall(require, "oil")
if not ok then
  return
end

oil.setup({
  view_options = {
    show_hidden = true
  }
})

vim.keymap.set("n", "-", require("oil").open, { desc = "Open parent directory" })
