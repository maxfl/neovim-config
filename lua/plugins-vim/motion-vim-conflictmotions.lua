return {
	"inkarkat/vim-ConflictMotions",
	dependencies = {
		{
			"inkarkat/vim-CountJump",
			dependencies = "inkarkat/vim-ingo-library",
		},
		"tpope/vim-repeat",
		"inkarkat/vim-visualrepeat",
	},
	keys = {
		{ "<leader>=.", desc = "take this" },
		{ "<leader>=>", desc = "take theirs" },
		{ "<leader>=|", desc = "take base" },
		{ "<leader>=<", desc = "take ours" },
		{ "<leader>=d", desc = "take none" },
	},
	init = function()
		vim.g.ConflictMotions_TakeMappingPrefix = "<Leader>="
	end,
}
