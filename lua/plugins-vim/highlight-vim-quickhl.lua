return {
	"t9md/vim-quickhl",
	keys = {
		{ "<leader>hm", "<Plug>(quickhl-manual-this)", mode = { "n", "x" }, desc = "quichl this" },
		{ "<leader>hn", "<Plug>(quickhl-manual-reset)", mode = { "n", "x" }, desc = "quichl reset" },
		{ "<leader>h,", "<Plug>(quickhl-manual-go-to-prev)", desc = "quckhl prev" },
		{ "<leader>h.", "<Plug>(quickhl-manual-go-to-next)", desc = "quckhl next" },
		{
			"<leader>hM",
			[[<CMD>exe 'QuickhlManualAdd! \<'.expand('<cword>').'\>'<CR>]],
			mode = { "n", "x" },
			desc = "quckhl add word",
		},
		{
			"<leader>hN",
			[[<CMD>exe 'QuickhlManualDelete! \<'.expand('<cword>').'\>'<CR>]],
			mode = { "n", "x" },
			desc = "quckhl delete word",
		},
		{ "<leader>hH", "<Plug>(operator-quickhl-manual-this-motion)", desc = "quckhl motion" },
	},
	cmd = { "QuickhlManualAdd", "QuickhlManualDelete" },
}
