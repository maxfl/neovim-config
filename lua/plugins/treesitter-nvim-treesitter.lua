return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	priority = 60,
	build = function()
		vim.cmd(":TSUpdate")
	end,
	init = function()
		vim.api.nvim_set_keymap("n", "<Leader>uT", "<CMD>TSUpdate<CR>", { desc = "Restart TreeSitter" })
	end,
	config = function()
		local ts = require("nvim-treesitter")

		ts.install({
			"python",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"bash",
			"json",
			"yaml",
			"toml",
			"markdown",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"python",
				"lua",
				"vim",
				"vimdoc",
				"query",
				"bash",
				"json",
				"yaml",
				"toml",
				"markdown",
			},
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
