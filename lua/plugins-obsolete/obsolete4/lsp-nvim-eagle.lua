return {
	-- "soulis-1256/eagle.nvim", -- original
	"hareki/eagle.nvim", -- fork
	enabled = false,
	config = function()
		local hh = require("eagle")
		hh.setup({
			mouse_mode = false,
			keyboard_mode = true,
            -- close_on_cmd = false,
            -- render_delay = 500
		})
		vim.keymap.set("n", "<leader>de", ":EagleWin<CR>", { noremap = true, silent = true })

		-- vim.keymap.del("n", "<MouseMove>")
		-- vim.keymap.set("n", "<MouseMove>", hh.show_diagnostics, { silent = true })
		-- vim.api.nvim_del_augroup_by_name('ShowDiagnosticsOnModeChange')
	end,
}
