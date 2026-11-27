local M = {}
local typst_job

local function stop_typst()
	if typst_job then
		vim.fn.jobstop(typst_job)
		typst_job = nil
	end
end

function M.start()
	if vim.bo.filetype ~= "typst" then
		vim.cmd("LivePreview start")
		return
	end

	local file = vim.api.nvim_buf_get_name(0)
	if vim.fn.filereadable(file) ~= 1 then
		vim.notify("Save the Typst file before starting the preview", vim.log.levels.WARN)
		return
	end
	if vim.fn.executable("tinymist") ~= 1 then
		vim.notify("Install Tinymist with :MasonInstall tinymist", vim.log.levels.ERROR)
		return
	end

	stop_typst()
	local job = vim.fn.jobstart({
		"tinymist",
		"preview",
		"--open",
		"--data-plane-host",
		"127.0.0.1:0",
		"--control-plane-host",
		"127.0.0.1:0",
		"--",
		file,
	}, {
		on_exit = function(id, code)
			if typst_job == id then
				typst_job = nil
				if code ~= 0 then
					vim.notify("Tinymist preview exited with code " .. code, vim.log.levels.ERROR)
				end
			end
		end,
	})
	if job > 0 then
		typst_job = job
	else
		vim.notify("Could not start the Tinymist preview", vim.log.levels.ERROR)
	end
end

function M.close()
	if vim.bo.filetype == "typst" then
		stop_typst()
	else
		vim.cmd("LivePreview close")
	end
end

return M
