return {
	"SirVer/ultisnips",
	dependencies = "honza/vim-snippets",
	cond = function()
		return vim.fn.has("python3")
	end,
    lazy= false,
	-- keys = { "<M-j>" },
	init = function()
        vim.g.UltiSnipsAutoTrigger = false
		-- vim.g.UltiSnipsExpandTrigger='<Tab>'
		vim.g.UltiSnipsExpandTrigger = "<M-j>"
		-- vim.g.UltiSnipsJumpForwardTrigger='<Tab>'
		-- vim.g.UltiSnipsJumpBackwardTrigger='<S-Tab>'
	end,
}
