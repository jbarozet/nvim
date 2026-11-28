-- ═══════════════════════════════════════════════════════════
-- SNACKS
-- ═══════════════════════════════════════════════════════════

vim.pack.add({
	{ src = "https://github.com/folke/snacks.nvim" },
})

local function navigate_left_from_explorer()
	vim.cmd.TmuxNavigateLeft()
end

-- Terminal detection can time out behind tmux, especially with extended keys.
-- Preserve tmux passthrough while telling Snacks which graphics protocol to use.
if vim.env.TMUX and vim.env.KITTY_WINDOW_ID then
	vim.env.SNACKS_KITTY = "true"
elseif vim.env.HC_TERMINAL_SOCKET then
	-- Herdr advertises itself as Ghostty, but its terminal implements the
	-- Kitty graphics protocol. Prefer Snacks' Kitty transport there.
	vim.env.SNACKS_KITTY = "true"
elseif vim.env.TERM_PROGRAM == "ghostty" then
	vim.env.SNACKS_GHOSTTY = "true"
end

require("snacks").setup({
	bigfile = { enabled = true },
	dashboard = { enabled = false },
	lazygit = { enabled = true },
	image = {
		enabled = true,
		-- Keep inline previews for Markdown and disable them only for Typst,
		-- where large placed images can occupy a surprising amount of space.
		doc = { enabled = true },
	},
	explorer = { enabled = true },
	indent = { enabled = true },
	input = { enabled = true },
	notifier = {
		enabled = true,
		timeout = 3000,
	},
	picker = {
		enabled = true,
		sources = {
			files = { hidden = true },
			explorer = {
				layout = { layout = { position = "right", width = 30, min_width = 30, border = "rounded" } },
				win = {
					input = {
						keys = {
							-- Explorer focus can be in the prompt/input window.
							["<BS>"] = { navigate_left_from_explorer, mode = { "n", "i" } },
							["<C-h>"] = { navigate_left_from_explorer, mode = { "n", "i" } },
						},
					},
					list = {
						keys = {
							-- Terminals may send Ctrl-h as Backspace. Keep both keys on
							-- window/pane navigation instead of Explorer's parent action.
							["<BS>"] = navigate_left_from_explorer,
							["<C-h>"] = navigate_left_from_explorer,
						},
					},
				},
			},
		},
	},
	quickfile = { enabled = true },
	scope = { enabled = true },
	scroll = { enabled = true },
	statuscolumn = { enabled = true },
	words = { enabled = true },
	styles = {
		notification = {
			-- wo = { wrap = true } -- Wrap notifications
		},
	},
})

-- Snacks' inline image previews are useful in Markdown, but placed Typst
-- images can create very large visual gaps in the editing buffer.
vim.api.nvim_create_autocmd("FileType", {
	pattern = "typst",
	callback = function(ev)
		vim.b[ev.buf].snacks_image_attached = true
	end,
})
