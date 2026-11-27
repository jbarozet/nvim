-- ═══════════════════════════════════════════════════════════
-- LSP CONFIGURATION
-- ═══════════════════════════════════════════════════════════

-- Setup keymaps when LSP attaches to a buffer
-- (blink capabilities are wired in plugin/blink.cmp.lua)

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		local opts = { buffer = ev.buf }

		-- Go to definition (Snacks picker)
		vim.keymap.set("n", "gd", function()
			Snacks.picker.lsp_definitions()
		end, { buffer = ev.buf, desc = "Show definition" })

		-- Find references with Snacks picker
		vim.keymap.set("n", "gr", function()
			Snacks.picker.lsp_references()
		end, { buffer = ev.buf, desc = "Show references" })

		-- Find implementations with Snacks picker
		vim.keymap.set("n", "gI", function()
			Snacks.picker.lsp_implementations()
		end, { buffer = ev.buf, desc = "Show implementations" })

		-- Find type definitions with Snacks picker
		vim.keymap.set("n", "gt", function()
			Snacks.picker.lsp_type_definitions()
		end, { buffer = ev.buf, desc = "Show type definitions" })

		-- Document symbols with Snacks picker
		vim.keymap.set("n", "<leader>ds", function()
			Snacks.picker.lsp_symbols()
		end, { buffer = ev.buf, desc = "Show symbols" })

		-- Workspace symbols with Snacks picker
		vim.keymap.set("n", "<leader>ws", function()
			Snacks.picker.lsp_workspace_symbols()
		end, { buffer = ev.buf, desc = "Show Workspace symbols" })

		-- Diagnostics with Snacks picker
		vim.keymap.set("n", "<leader>dd", function()
			Snacks.picker.diagnostics()
		end, { buffer = ev.buf, desc = "Show diagnostics" })

		-- Other LSP mappings
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Rename symbol" })
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "Code action" })
	end,
})

vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
})

local servers = {
	"bashls",
	"jsonls",
	"lua_ls",
	"marksman",
	"pyright",
	"rust_analyzer",
	"terraformls",
	"tinymist",
	"ts_ls",
	"yamlls",
}

require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = servers,
	automatic_enable = servers,
})
require("mason-tool-installer").setup({
	ensure_installed = { "prettier", "stylua", "ruff", "typstyle" },
})

-- ═══════════════════════════════════════════════════════════
-- Remove the warning on undefined global vim
-- ═══════════════════════════════════════════════════════════

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
		},
	},
})
