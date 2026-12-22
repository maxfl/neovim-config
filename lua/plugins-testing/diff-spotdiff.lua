return {
	"rickhowe/spotdiff.vim",
	cmd = { "Diffthis", "Diffoff", "Diffupdate" },
	cond = function()
		return vim.o.diff
	end,
}
