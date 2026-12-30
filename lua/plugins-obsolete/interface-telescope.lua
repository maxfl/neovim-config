return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "kyazdani42/nvim-web-devicons" },
	-- priority = 60,
	keys = {
		{ "<Leader>]/", "<CMD>Telescope current_buffer_fuzzy_find<CR>", desc = "fuzzy find (buffer)" },
	},
	config = function()
		local actions = require("telescope.actions")
		require("telescope").setup({
			defaults = {
				layout_strategy = "vertical",
				mappings = {
					n = {
						["d"] = actions.delete_buffer,
						["<c-d>"] = actions.delete_buffer,
					},
					i = {
						["<c-d>"] = actions.delete_buffer,
					},
				},
			},
			pickers = {
				find_files = {
					follow = true,
					-- no_ignore = true,
					-- no_ignore_parent = true,
				},
			},
		})
	end,
}
