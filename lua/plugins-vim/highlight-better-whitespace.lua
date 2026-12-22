return {
	"ntpeters/vim-better-whitespace",
	cmd = "EnableStripWhitespaceOnSave",
	ft = { "python", "lua", "cpp", "vim", "sh", "fish" },
	keys = {
		{ "<Leader>rts", "<CMD>StripWhitespace<CR>", noremap = true, desc="Strip whitespace" },
	},
	init = function()
		vim.g.better_whitespace_enabled = false
		vim.g.strip_whitespace_on_save = false
		vim.g.strip_whitespace_confirm = false
	end,
	config = function()
		vim.cmd([[
            autocmd FileType python,lua,cpp,vim,sh,fish :silent EnableStripWhitespaceOnSave
        ]])
	end,
}
