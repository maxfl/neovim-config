return {
	"nvim-focus/focus.nvim",
	lazy = false,
	keys = {
		{ "<M-h>", "<CMD>FocusSplitLeft<CR>", silent = true },
		{ "<M-j>", "<CMD>FocusSplitDown<CR>", silent = true },
		{ "<M-k>", "<CMD>FocusSplitUp<CR>", silent = true },
		{ "<M-l>", "<CMD>FocusSplitRight<CR>", silent = true },
		{ "<M-w>", "<CMD>close<CR>", silent = true },
		{ "<M-m>", "<CMD>FocusMaxOrEqual<CR>", silent = true },
		{ "<M-S-m>", "<CMD>FocusEqualise<CR>", silent = true },
		{ "<Leader>wT", "<CMD>FocusToggle<CR>", silent = true },
		{ "<Leader>w=", "<CMD>FocusEqualise<CR>", silent = true },
		{ "<Leader>wf", "<CMD>FocusMaximise<CR>", silent = true },
		{ "<M-->", "<CMD>tabprev<CR>" },
		{ "<M-=>", "<CMD>tabnext<CR>" },
		{ "<M-S-=>", "<CMD>tabnew<CR>" },
		{ "<M-+>", "<CMD>tabnew<CR>" },
	},
	config = function()
		require("focus").setup({
			enable = true,
			commands = true,
			ui = {
				relativenumber = true,
				hybridnumber = true,
				absolutenumber_unfocussed = true,
				cursorline = false,
				signcolumn = false,
				winhighlight = false,
			},
			autoresize = {
				enable = false,
			},
		})

		--
		-- Ignores
		--
		local ignore_buftypes = { "nofile", "prompt", "popup", "terminal" }
		local ignore_filetypes = { "neoterm", "lazygit" }

		augroup = vim.api.nvim_create_augroup("FocusDisable", { clear = true })

		vim.api.nvim_create_autocmd("WinEnter", {
			group = augroup,
			callback = function(_)
				if vim.tbl_contains(ignore_buftypes, vim.bo.buftype) then
					vim.w.focus_disable = true
					-- else
					--     vim.w.focus_disable = false
				end
			end,
			desc = "Disable focus autoresize for BufType",
		})

		vim.api.nvim_create_autocmd("FileType", {
			group = augroup,
			callback = function(_)
				if vim.tbl_contains(ignore_filetypes, vim.bo.filetype) then
					vim.b.focus_disable = true
				end
			end,
			desc = "Disable focus autoresize for FileType",
		})
	end,
}
