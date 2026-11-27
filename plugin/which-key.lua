-- ═══════════════════════════════════════════════════════════
-- WHICH KEY
-- ═══════════════════════════════════════════════════════════

vim.pack.add({
	{ src = "https://github.com/folke/which-key.nvim" },
})
require("which-key").setup({
	spec = {
		{ "<leader>b", group = "Buffers" },
		{ "<leader>c", group = "Code" },
		{ "<leader>d", group = "Diagnostics & Symbols" },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
		{ "<leader>m", group = "Markdown & Preview" },
		{ "<leader>p", group = "Plugins" },
		{ "<leader>q", group = "Quit" },
		{ "<leader>r", group = "Refactor" },
		{ "<leader>s", group = "Splits & Spelling" },
		{ "<leader>t", group = "Toggles" },
		{ "<leader>u", group = "Utilities" },
		{ "<leader>w", group = "Windows & Workspace" },
		{ "<leader>x", group = "Quickfix & Location Lists" },
		{ "<leader><tab>", group = "Tabs" },
	},
})
