return {
	-- 'eugen0329/vim-esearch', -- original
	-- "mario-amazing/vim-esearch", -- fork
	"maxfl/vim-esearch", -- my fork
	keys = { "<Leader>ff" },
	config = function()
		vim.g.esearch = {
			root_markers = {},
			case = "smart",
			win_map = {
				{ "n", "yf", "<CMD>call setreg(esearch#util#clipboard_reg(), b:esearch.filename())<cr>" },
				{ "n", "t", '<CMD>call b:esearch.open("NewTabdrop")<cr>' },
				{ "n", "+", "<CMD>call esearch#init(extend(b:esearch, AddAfter(+v:count1)))<cr>" },
				{ "n", "-", "<CMD>call esearch#init(extend(b:esearch, AddAfter(-v:count1)))<cr>" },
				{ "n", "gq", "<CMD>call esearch#init(extend(copy(b:esearch), to_quickfix))<cr>" },
				{ "n", "gsp", "<CMD>call esearch#init(extend(b:esearch, sort_by_path))<cr>" },
				{ "n", "gsd", "<CMD>call esearch#init(extend(b:esearch, sort_by_date))<cr>" },
			},
		}
		vim.api.nvim_create_autocmd("User", {
			group = vim.api.nvim_create_augroup("MyConfig", { clear = true }),
			pattern = "esearch_win_config",
			desc = "Esearch options",
			callback = function()
				vim.o.wrap = true
			end,
		})
		vim.cmd([[
             let g:sort_by_path = {'adapters': {'rg': {'options': '--sort path'}}}
             let g:sort_by_date = {'adapters': {'rg': {'options': '--sort modified'}}}
             let g:to_quickfix = {'out': 'qflist'}
             let g:AddAfter = {n -> {'after': b:esearch.after + n, 'backend': 'system'}}
        ]])
	end,
}
