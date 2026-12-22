return {
	"andymass/vim-matchup",
	keys = { "%", "g%", "[%", "]%", "z%" },
	config = function()
		vim.cmd([[
            au FileType text,txt let b:match_words="“:”,‘:’,«:»,„:“"
            ]])
		-- vim.g.matchup_matchparen_enabled = false
	end,
}
