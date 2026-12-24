return {
	"inkarkat/vim-RepeatableYank",
	dependencies = {
		"inkarkat/vim-ingo-library",
		"tpope/vim-repeat",
		"inkarkat/vim-visualrepeat",
	},
	keys = {
		{ "gyy", mode = "n" },
		{ "gy", mode = "x" },
		{ "gyly", mode = { "n", "x" } },
	},
}
