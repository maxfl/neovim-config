return {
	"t9md/vim-choosewin",
    keys = {
        { "<Leader>-", "<Plug>(choosewin)", desc = "choosewin" },
        { "<Leader>wc", "<Plug>(choosewin)", desc = "choosewin" },
    },
	config = function()
		vim.g.choosewin_overlay_enable = true
	end,
}
