return {
	-- "RRethy/nvim-treesitter-textsubjects",
	"kevintraver/nvim-treesitter-textsubjects",
	dependencies = "nvim-treesitter/nvim-treesitter",
	opts = {
		prev_selection = ",",
		keymaps = {
			["."] = "textsubjects-smart",
			[";"] = "textsubjects-container-outer",
			["i;"] = "textsubjects-container-inner",
		},
	},
}
