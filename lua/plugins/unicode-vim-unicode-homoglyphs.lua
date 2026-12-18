return {
	-- search for hidden unicode characters
	"Konfekt/vim-unicode-homoglyphs",
	keys = {
		{ "<Leader>uh", "<plug>(HighlightHomoglyphs)", desc = "Highlight homoglyphs" },
		{
			"<Leader>uH",
			"<plug>(NormalizeHomoglyphs)",
			mode = { "x", "n" },
			desc = "Normalize homoglyphs",
		},
	},
	init = function()
		vim.g.is_homoglyph_on = false
	end,
}
