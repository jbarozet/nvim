-- ═══════════════════════════════════════════════════════════
-- COLOR SCHEME
-- ═══════════════════════════════════════════════════════════

vim.pack.add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } })
-- Match the Herdr desktop app's Graphite terminal background.
local background = "#17191D"
require("catppuccin").setup({
	color_overrides = {
		mocha = {
			base = background,
			mantle = background,
			crust = background,
		},
	},
})
vim.cmd.colorscheme("catppuccin-mocha")

-- Custom diagnostic line highlights must be set after the colorscheme
-- or it will overwrite them.
local palette = {
	err = "#51202A",
	warn = "#3B3B1B",
	info = "#1F3342",
	hint = "#1E2E1E",
}
vim.api.nvim_set_hl(0, "DiagnosticErrorLine", { bg = palette.err, blend = 20 })
vim.api.nvim_set_hl(0, "DiagnosticWarnLine", { bg = palette.warn, blend = 15 })
vim.api.nvim_set_hl(0, "DiagnosticInfoLine", { bg = palette.info, blend = 10 })
vim.api.nvim_set_hl(0, "DiagnosticHintLine", { bg = palette.hint, blend = 10 })

-- Give Typst headings a little more visual hierarchy in the editor.
-- the level-specific groups also work when the parser exposes heading levels like Markdown does.
local typst_headings = {
	["@markup.heading.typst"] = { fg = "#89B4FA", bold = true },
	["@markup.heading.1.typst"] = { fg = "#CBA6F7", bold = true },
	["@markup.heading.2.typst"] = { fg = "#89B4FA", bold = true },
	["@markup.heading.3.typst"] = { fg = "#94E2D5", bold = true },
	["@markup.heading.4.typst"] = { fg = "#A6E3A1", bold = true },
	["@markup.heading.5.typst"] = { fg = "#F9E2AF", bold = true },
	["@markup.heading.6.typst"] = { fg = "#FAB387", bold = true },
}
for group, opts in pairs(typst_headings) do
	vim.api.nvim_set_hl(0, group, opts)
end
