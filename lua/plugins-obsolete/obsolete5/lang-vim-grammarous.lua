-- works with languagetool 5.9 (which has --api flag for xml output)
-- which works with jre-9
-- $ archlinux-java set ...
return {
	"ilya-bobyr/vim-grammarous",
	keys = {
		{ "<Leader>sc", "<CMD>GrammarousCheck<CR>", desc = "Grammarous: check" },
		{ "<Leader>sr", "<CMD>GrammarousReset<CR>", desc = "Grammarous: reset" },
	},
	cmd = {
		"<CMD>GrammarousCheck<CR>",
		"<CMD>GrammarousReset<CR>",
	},
	config = function()
		vim.g["grammarous#languagetool_cmd"] = "/usr/bin/languagetool"
		vim.g["grammarous#use_vim_spelllang"] = false
		vim.g["grammarous#default_lang"] = "en-US"
	end,
}
