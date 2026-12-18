return {
	"linrongbin16/gitlinker.nvim",
	keys = {
		{
			"<leader>gl",
			"<CMD>GitLink<CR>",
			desc = "copy link",
			silent = true,
		},
		{
			"<leader>gL",
			"<CMD>GitLink!<CR>",
			desc = "open link",
			silent = true,
		},
	},
	config = function()
		require("gitlinker").setup({
			router = {
				browse = {
					["^git.jinr.ru"] = "https://git.jinr.ru/"
						.. "{_A.USER}/"
						.. "{_A.REPO}/blob/"
						.. "{_A.REV}/"
						.. "{_A.FILE}"
						.. "#L{_A.LSTART}"
						.. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}",
					["^code.ihep.ac.cn"] = "https://code.ihep.ac.cn/"
						.. "{_A.USER}/"
						.. "{_A.REPO}/blob/"
						.. "{_A.REV}/"
						.. "{_A.FILE}"
						.. "#L{_A.LSTART}"
						.. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}",
				},
				blame = {
					["^git.jinr.ru"] = "https://git.jinr.ru/"
						.. "{_A.USER}/"
						.. "{_A.REPO}/blame/"
						.. "{_A.REV}/"
						.. "{_A.FILE}"
						.. "#L{_A.LSTART}"
						.. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}",
					["^code.ihep.ac.cn"] = "https://code.ihep.ac.cn/"
						.. "{_A.USER}/"
						.. "{_A.REPO}/blame/"
						.. "{_A.REV}/"
						.. "{_A.FILE}"
						.. "#L{_A.LSTART}"
						.. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}",
				},
			},
		})
	end,
}
