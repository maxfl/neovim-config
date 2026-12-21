return {
	"dhruvasagar/vim-table-mode",
	keys = { "<Leader>tm" },
	init = function()
		vim.g.table_mode_corner_corner = "|"
		vim.g.table_mode_corner = "|"
	end,
}
