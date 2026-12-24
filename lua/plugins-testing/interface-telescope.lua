return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "kyazdani42/nvim-web-devicons" },
	-- priority = 60,
	keys = {
		{ "<Leader>]/", "<CMD>Telescope current_buffer_fuzzy_find<CR>", desc = "fuzzy find (buffer)" },
		{ "<Leader>]b", "<CMD>Telescope buffers<CR>", desc = "buffers" },
		{ "<Leader>]c", "<CMD>Telescope commands<CR>", desc = "commands" },
		{
			"<Leader>]f",
			function()
				require("telescope.builtin").find_files()
			end,
			desc = "find files",
		},
		{ "<Leader>]g", "<CMD>Telescope live_grep<CR>", desc = "live_grep" },
		{ "<Leader>]o", "<CMD>Telescope oldfiles<CR>", desc = "old files" },
		{ "<Leader>]s", "<CMD>Telescope smart_open<CR>", desc = "smart_open" },
		{ "<Leader>]t", "<CMD>Telescope<CR>", desc = "telescope" },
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
