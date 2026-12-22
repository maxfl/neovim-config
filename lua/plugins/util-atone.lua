return {
    -- undo history
    "XXiaoA/atone.nvim",
    cmd = "Atone",
	keys = {
		{
			"<leader>uu",
            "<CMD>Atone toggle<CR>",
			desc = "undo history",
		},
	},
    opts = {}, -- your configuration here
}
