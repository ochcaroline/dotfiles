local neotest = require("neotest")

neotest.setup({
	summary = { open = "botright vsplit" },
	status = { virtual_text = true },
	output = { open_on_run = false },
	adapters = {
		require("neotest-golang")({ go_test_args = { "-v", "-race", "-count=1", "-timeout=60s" } }),
		require("neotest-python")({ dap = { justMyCode = false } }),
		require("neotest-vitest"),
	},
})

vim.diagnostic.config({
	virtual_text = {
		format = function(diagnostic)
			local message = diagnostic.message:gsub("\n", " "):gsub("\t", " "):gsub("%s+", " "):gsub("^%s+", "")
			return message
		end,
	},
}, vim.api.nvim_create_namespace("neotest"))

local function map(lhs, fn, desc)
	vim.keymap.set("n", lhs, fn, { desc = desc })
end
map("<leader>tr", neotest.run.run, "Run Nearest (Neotest)")
map("<leader>tt", function()
	neotest.run.run(vim.fn.expand("%"))
end, "Run File (Neotest)")
map("<leader>ts", neotest.summary.toggle, "Toggle Summary (Neotest)")
map("<leader>to", neotest.output_panel.toggle, "Toggle Output (Neotest)")
map("<leader>td", function()
	neotest.run.run({ strategy = "dap" })
end, "Debug Nearest (Neotest)")
map("<leader>tx", function()
	require("dap").terminate()
	pcall(function()
		require("dapui").close()
	end)
	neotest.summary.close()
	neotest.output_panel.close()
end, "Stop Debug Session (Neotest)")
