local M = {}
local watchers = {}

function M.open_in_skim()
	if vim.bo.filetype ~= "typst" then
		vim.notify("Open a Typst file to preview it in Skim", vim.log.levels.WARN)
		return
	end

	local file = vim.api.nvim_buf_get_name(0)
	if vim.fn.filereadable(file) ~= 1 then
		vim.notify("Save the Typst file before starting the preview", vim.log.levels.WARN)
		return
	end
	if vim.fn.has("mac") ~= 1 or vim.fn.executable("typst") ~= 1 then
		vim.notify("Skim preview requires macOS and the Typst CLI", vim.log.levels.ERROR)
		return
	end

	if watchers[file] then
		vim.cmd.sbuffer(watchers[file])
		return
	end

	vim.cmd("botright 10new")
	local terminal = vim.api.nvim_get_current_buf()
	local job = vim.fn.jobstart({ "typst", "watch", "--open=Skim", file }, {
		term = true,
		on_exit = function()
			watchers[file] = nil
		end,
	})
	if job > 0 then
		watchers[file] = terminal
	else
		vim.api.nvim_buf_delete(terminal, { force = true })
		vim.notify("Could not start Typst watch", vim.log.levels.ERROR)
	end
end

return M
