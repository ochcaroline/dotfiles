-- vim.keymap.set("n", "<leader>fe", vim.cmd.Ex, { noremap = true })
vim.keymap.set("n", "<leader>fe", "<CMD>Oil<CR>", { desc = "Open Oil" })

vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete Buffer" })

vim.keymap.set("n", "<leader>ee", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>", { desc = "Go: return err" })

vim.keymap.set({ "n", "v" }, "d", '"_d', { desc = "Delete without yanking" })

vim.keymap.set("n", "<leader>wd", "<cmd>close<CR>", { desc = "Close window" })

vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" })

-- Neovim's default gr* LSP maps (grr, gra, grn, ...) make `gr` wait for timeoutlen
for _, lhs in ipairs({ "grr", "gra", "grn", "gri", "grt", "grx" }) do
	vim.keymap.del("n", lhs)
end

vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP hover" })
vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })
vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename symbol" })

-- Recording moved to <leader>q; plain `q` only stops a running recording
vim.keymap.set("n", "<leader>q", "q", { desc = "Record macro" })
vim.keymap.set("n", "q", function()
	return vim.fn.reg_recording() == "" and "" or "q"
end, { expr = true, desc = "Stop macro recording" })

vim.keymap.set("n", "<leader>ct", "<cmd>CloakPreviewLine<CR>", { desc = "Cloak preview line" })

vim.keymap.set("n", "<leader>ww", function()
	vim.wo.wrap = not vim.wo.wrap
end, { desc = "toggle wrap :)" })
