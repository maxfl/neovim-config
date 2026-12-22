return {
	"ryutaro-asada/partial-diff.nvim",
	keys = {
		{
			"<leader>dpf",
			":PartialDiffFrom<CR>",
			desc = "diff from",
			mode = { "x" },
		},
		{
			"<leader>dpt",
			":PartialDiffTo<CR>",
			desc = "diff to",
			mode = { "x" },
		},
		{
			"<leader>dpd",
			":PartialDiffDelete<CR>",
			desc = "diff delete",
		},
	},
	config = true,
}
