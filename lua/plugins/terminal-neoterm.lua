return {
	"kassio/neoterm",
	cond = function()
		return not vim.o.diff
	end,
	cmd = { "Tnew" },
	keys = {
		{ "<M-t>", "<CMD>Tnew<CR>" },
		{ "<M-T>", "<CMD>Tnew<CR>i" },
	},
	config = function()
		vim.g.neoterm_shell = "/usr/bin/fish"
		vim.g.neoterm_automap_keys = "<Leader>qm"
		vim.g.neoterm_repl_python = ""
	end,
}
