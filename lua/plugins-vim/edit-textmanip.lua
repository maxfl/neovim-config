return {
	"t9md/vim-textmanip",
	keys = {
		{ "<C-j>", "<Plug>(textmanip-move-down)", mode = "x" },
		{ "<C-k>", "<Plug>(textmanip-move-up)", mode = "x" },
		{ "<C-h>", "<Plug>(textmanip-move-left)", mode = "x" },
		{ "<C-l>", "<Plug>(textmanip-move-right)", mode = "x" },
	},
	init = function()
		vim.g.textmanip_enable_mappings = false
		vim.g.textmanip_move_ignore_shiftwidth = true
	end,
	config = function()
		vim.cmd([[
            function! TMoff()
                set ei+=TextYankPost
            endfunction
            function! TMon()
                set ei-=TextYankPost
            endfunction
        ]])
	end,
}
