-- ═══════════════════════════════════════════════════════════
-- TREESITTER
-- ═══════════════════════════════════════════════════════════

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

local treesitter = require("nvim-treesitter")
local parsers = {
	"bash",
	"gitcommit",
	"hcl",
	"javascript",
	"json",
	"json5",
	"lua",
	"markdown",
	"markdown_inline",
	"python",
	"rust",
	"terraform",
	"toml",
	"tsx",
	"typescript",
	"typst",
	"yaml",
}

vim.api.nvim_create_user_command("TSInstallConfig", function()
	if vim.fn.executable("tree-sitter") == 0 then
		vim.notify(
			"Install the tree-sitter CLI (0.26.1 or newer) before running :TSInstallConfig",
			vim.log.levels.ERROR
		)
		return
	end
	treesitter.install(parsers)
end, { desc = "Install the parsers used by this configuration" })

vim.treesitter.language.register("json5", "jsonc")

local group = vim.api.nvim_create_augroup("user_treesitter", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
		if lang and vim.treesitter.language.add(lang) and vim.treesitter.query.get(lang, "highlights") then
			vim.treesitter.start(ev.buf, lang)
		end
	end,
})

vim.api.nvim_create_autocmd("BufWinEnter", {
	group = group,
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
		if lang and vim.treesitter.language.add(lang) and vim.treesitter.query.get(lang, "folds") then
			vim.wo[0][0].foldmethod = "expr"
			vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
		end
	end,
})
