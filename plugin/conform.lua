-- ═══════════════════════════════════════════════════════════
-- CONFORM
-- Formatter runner — invokes prettier, stylua, ruff, etc.
-- as subprocesses, with LSP format as fallback.
-- ═══════════════════════════════════════════════════════════

vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
})

require("conform").setup({
	formatters = {
		typstyle = {
			prepend_args = { "--line-width", "100" },
		},
	},
	formatters_by_ft = {
		javascript = { "prettier" },
		typescript = { "prettier" },
		javascriptreact = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		lua = { "stylua" },
		python = { "ruff_format" },
		typst = { "typstyle" },
	},
	default_format_opts = { lsp_format = "fallback" },
	format_on_save = function()
		if vim.g.autoformat then
			return { timeout_ms = 500 }
		end
	end,
})
