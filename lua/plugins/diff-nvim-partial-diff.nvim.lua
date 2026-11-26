return {
	"ryutaro-asada/partial-diff.nvim",
	config = function()
		require("partial-diff").setup({})

		pcall(function()
			require("which-key").add({
				{
					"<leader>dp",
					group = "partial diff",
				},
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
			})
		end)
	end,
}
