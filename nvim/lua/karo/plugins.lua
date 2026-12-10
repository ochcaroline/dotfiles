local gh = function(repo, version)
	return { src = "https://github.com/" .. repo, version = version }
end

-- post-install/update hooks, must be registered before vim.pack.add
local builds = {
	["nvim-treesitter"] = ":TSUpdate",
	["CopilotChat.nvim"] = { "make", "tiktoken" },
}
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local data = ev.data
		local build = builds[data.spec.name]
		if not build or data.kind == "delete" then
			return
		end
		if type(build) == "string" then
			if not data.active then
				vim.cmd.packadd(data.spec.name)
			end
			vim.cmd(build)
		else
			vim.system(build, { cwd = data.path })
		end
	end,
})

vim.pack.add({
	gh("vague-theme/vague.nvim"),
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-mini/mini.nvim"),
	gh("stevearc/oil.nvim"),
	gh("mbbill/undotree"),
	gh("ThePrimeagen/harpoon", "harpoon2"),
	gh("laytan/cloak.nvim"),
	gh("ochcaroline/dum.nvim"),
	gh("ochcaroline/legit.nvim"),
	gh("nvim-treesitter/nvim-treesitter", "main"),
	gh("nvim-treesitter/nvim-treesitter-context"),
	gh("mason-org/mason.nvim"),
	gh("neovim/nvim-lspconfig"),
	gh("qvalentin/helm-ls.nvim"),
	gh("saghen/blink.cmp", vim.version.range("1.*")),
	gh("folke/lazydev.nvim"),
	gh("stevearc/conform.nvim"),
	gh("CopilotC-Nvim/CopilotChat.nvim"),
	gh("nvim-neotest/nvim-nio"),
	gh("mfussenegger/nvim-dap"),
	gh("rcarriga/nvim-dap-ui"),
	gh("leoluz/nvim-dap-go"),
	gh("mfussenegger/nvim-dap-python"),
	gh("nvim-neotest/neotest"),
	gh("fredrikaverpil/neotest-golang"),
	gh("nvim-neotest/neotest-python"),
	gh("marilari88/neotest-vitest"),
})

-- theme
require("vague").setup({ transparent = true })
vim.cmd("colorscheme vague")

-- mini
require("mini.ai").setup()
require("mini.comment").setup()
require("mini.icons").setup()
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.extra").setup()
require("mini.pick").setup({
	window = {
		config = function()
			return { width = vim.o.columns }
		end,
	},
})
vim.ui.select = MiniPick.ui_select

-- rg flags (hidden files, ignore globs) shared by the files and grep pickers
vim.env.RIPGREP_CONFIG_PATH = vim.fn.stdpath("config") .. "/ripgreprc"

local pick = MiniPick.builtin
local extra = MiniExtra.pickers
vim.keymap.set("n", "<leader>ff", function()
	pick.files({ tool = "rg" }, { source = { name = "Files" } })
end, { desc = "Get all files in the dir" })
vim.keymap.set("n", "<leader>/", pick.grep_live, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", pick.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>of", extra.oldfiles, { desc = "Old files" })
vim.keymap.set("n", "gr", function()
	extra.lsp({ scope = "references" })
end, { desc = "Go to references" })
vim.keymap.set("n", "gd", function()
	extra.lsp({ scope = "definition" })
end, { desc = "Go to definition" })
vim.keymap.set("n", "gs", function()
	extra.lsp({ scope = "document_symbol" })
end, { desc = "Go to symbol" })
vim.keymap.set("n", "gf", vim.diagnostic.open_float, { desc = "Diagnostic float" })

-- file/navigation
require("oil").setup({
	default_file_explorer = true,
	delete_to_trash = true,
	skip_confirm_for_simple_edits = true,
	view_options = {
		show_hidden = true,
		natural_order = true,
		is_always_hidden = function(name)
			return name == ".git"
				or name == "node_modules"
				or name == ".venv"
				or name == "venv"
				or name == "__pycache__"
				or name == ".mypy_cache"
				or name == ".pytest_cache"
				or name == ".ruff_cache"
				or name == "dist"
				or name == ".next"
				or name == ".nuxt"
				or name == "vendor"
				or name == ".DS_Store"
		end,
	},
})

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Undotree" })

local harpoon = require("harpoon")
harpoon.setup()
vim.keymap.set("n", "<leader>H", function()
	harpoon:list():add()
end, { desc = "Harpoon add file" })
vim.keymap.set("n", "<leader>h", function()
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon menu" })
for i = 1, 5 do
	vim.keymap.set("n", "<leader>" .. i, function()
		harpoon:list():select(i)
	end, { desc = "Harpoon file " .. i })
end

-- misc
require("cloak").setup({
	patterns = {
		{
			file_pattern = { ".env*", "liquibase.properties", ".secrets" },
			cloak_pattern = { "=.+", ":.+" },
			replace = nil,
		},
	},
})
require("legit").setup()
require("dum").setup({
	provider = "opencode",
	opencode = { model = "opencode/gpt-5.6-luna" },
})

-- treesitter
local ensureInstalled = {
	"zsh",
	"javascript",
	"typescript",
	"tsx",
	"jsx",
	"vue",
	"go",
	"gomod",
	"gosum",
	"gowork",
	"lua",
	"python",
	"ruby", -- used by `Brewfile`
	"sql",
	"vim",
	"json",
	"toml",
	"xml", -- also used by .plist and .svg files, since they are basically xml
	"yaml",
	"css",
	"html",
	"helm",
	"markdown",
	"markdown_inline",
	"diff",
	"dockerfile",
	"editorconfig",
	"git_config",
	"git_rebase",
	"gitattributes",
	"gitcommit",
	"gitignore",
	"requirements", -- python's `requirements.txt`
	"vimdoc", -- `:help` files
	"jsdoc",
	"luadoc",
	"luap", -- lua patterns
	"regex",
	"bash", -- embedded in GitHub Actions, etc.
	"powershell",
}

if vim.fn.executable("tree-sitter") == 1 then
	vim.defer_fn(function()
		require("nvim-treesitter").install(ensureInstalled)
	end, 2000)
else
	vim.notify("`tree-sitter-cli` not found. Skipping auto-install of parsers.", vim.log.levels.WARN, {
		title = "Treesitter",
	})
end

vim.api.nvim_create_autocmd("FileType", {
	desc = "User: enable treesitter highlighting",
	callback = function(ctx)
		local hasStarted = pcall(vim.treesitter.start, ctx.buf) -- errors for filetypes with no parser
		local dontUseTreesitterIndent = { "zsh", "bash", "markdown", "javascript" }
		if hasStarted and not vim.list_contains(dontUseTreesitterIndent, ctx.match) then
			vim.bo[ctx.buf].indentexpr = "v:lua.require('nvim-treesitter').indentexpr()"
		end
	end,
})

vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
	desc = "User: highlights for the Treesitter `comments` parser",
	callback = function()
		-- https://github.com/stsewd/tree-sitter-comment/issues/22
		vim.api.nvim_set_hl(0, "@lsp.type.comment", {})
		vim.api.nvim_set_hl(0, "@comment.bold", { bold = true })
	end,
})

require("treesitter-context").setup({
	enable = true,
	max_lines = 2,
	trim_scope = "outer",
	mode = "cursor",
	patterns = {
		css = { "rule_set", "selector_list", "block" },
		scss = { "rule_set", "selector_list", "block", "mixin_statement" },
	},
})

-- mason: installs binaries only, servers are configured in karo.post.lsp
require("mason").setup()
local mason_packages = {
	"goimports",
	"gofumpt",
	"prettier",
	"delve",
	"debugpy",
	"js-debug-adapter",
	"bash-language-server",
	"html-lsp",
	"css-lsp",
	"typescript-language-server",
	"vue-language-server",
	"stylua",
	"lua-language-server",
	"gopls",
	"basedpyright",
	"ruff",
	"marksman",
	"json-lsp",
	"yaml-language-server",
	"helm-ls",
	"gh-actions-language-server",
}
require("mason-registry").refresh(function()
	local registry = require("mason-registry")
	for _, name in ipairs(mason_packages) do
		local ok, pkg = pcall(registry.get_package, name)
		if ok and not pkg:is_installed() then
			pkg:install()
		end
	end
end)

vim.api.nvim_create_autocmd("FileType", {
	pattern = "helm",
	once = true,
	callback = function()
		require("helm-ls").setup({})
	end,
})

-- completion
require("lazydev").setup({
	library = {
		{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
	},
})

require("blink.cmp").setup({
	keymap = {
		preset = "default",
		["<Up>"] = { "select_prev", "fallback" },
		["<Down>"] = { "select_next", "fallback" },
		["<Tab>"] = { "accept", "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
		["<C-Tab>"] = { "hide", "fallback" },
	},
	appearance = { nerd_font_variant = "mono" },
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 500 },
	},
	sources = {
		default = { "lazydev", "lsp", "path", "snippets", "buffer" },
		providers = {
			lazydev = {
				name = "LazyDev",
				module = "lazydev.integrations.blink",
				score_offset = 100,
			},
		},
	},
	fuzzy = { implementation = "lua" },
	signature = { enabled = true },
})

-- formatting
local conform = require("conform")
conform.setup({
	formatters_by_ft = {
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		vue = { "prettier" },
		css = { "prettier" },
		scss = { "prettier" },
		html = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		lua = { "stylua" },
		go = { "goimports", "gofmt" },
	},
	format_on_save = {
		lsp_fallback = true,
		async = false,
		timeout_ms = 3000,
	},
})
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	conform.format({ lsp_fallback = true, async = false, timeout_ms = 1000 })
end, { desc = "Format file or range (in visual mode)" })

-- copilot chat
do
	local model = "gpt-5.6-luna"
	local user = vim.env.USER or "User"
	user = user:sub(1, 1):upper() .. user:sub(2)
	vim.opt.splitright = true
	require("CopilotChat").setup({
		auto_insert_mode = true,
		headers = {
			user = "  " .. user .. " ",
			assistant = "  " .. model,
			tool = "󰊳  Tool ",
		},
		window = { width = 0.4 },
		model = model,
		resources = "buffer",
	})
	vim.keymap.set({ "n", "x" }, "<leader>aa", function()
		require("CopilotChat").toggle()
	end, { desc = "Toggle CopilotChat" })
	vim.api.nvim_create_autocmd("BufEnter", {
		pattern = "copilot-chat",
		callback = function()
			vim.opt_local.relativenumber = false
			vim.opt_local.number = false
		end,
	})
end
