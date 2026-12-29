return {
	-- "RRethy/nvim-treesitter-textsubjects",
	"kevintraver/nvim-treesitter-textsubjects",
	dependencies = "nvim-treesitter/nvim-treesitter",
	config = function()
		require("nvim-treesitter-textsubjects").configure({
			prev_selection = ",",
			keymaps = {
				["."] = "textsubjects-smart",
				["a;"] = "textsubjects-container-outer",
				["i;"] = "textsubjects-container-inner",
			},
		})
	end,
}
