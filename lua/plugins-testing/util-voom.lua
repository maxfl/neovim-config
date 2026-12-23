return {
	"vim-voom/voom",
	cmd = {
		"Voom",
		"VoomToggle",
	},
	keys = {
		{ "<Leader>uv", "<CMD>VoomToggle<CR>", desc = "outline (voom)", silent = true },
	},
	init = function()
		vim.g.voom_ft_modes = {
			markdown = "markdown",
			python = "python",
			rst = "rest",
			tex = "latex",
			wiki = "wiki",
		}
		vim.g.voom_tab_key = "<C-Tab>"
	end,
	config = function()
		vim.g.voom_tree_width = 60
		vim.g.voom_tree_placement = "right"
	end,
}
