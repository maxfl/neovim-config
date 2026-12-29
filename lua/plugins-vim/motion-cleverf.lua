return {
	"rhysd/clever-f.vim",
	keys = {
        {"zf", "f", mode = { "n", "x", "o" }, desc="original f", noremap=true},
        {"zF", "F", mode = { "n", "x", "o" }, desc="original F", noremap=true},
        {"zt", "t", mode = { "n", "x", "o" }, desc="original t", noremap=true},
        {"zT", "T", mode = { "n", "x", "o" }, desc="original T", noremap=true},
        --
		{ "f", "<Plug>(clever-f-f)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "F", "<Plug>(clever-f-F)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "t", "<Plug>(clever-f-t)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "T", "<Plug>(clever-f-T)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "<Leader>fr", "<Plug>(clever-f-reset)", desc = "clever-f reset" },
		{ ";", "<Plug>(clever-f-repeat-forward)", desc = "clever-f reset" },
        -- cyrillic
		{ "а", "<Plug>(clever-f-f)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "А", "<Plug>(clever-f-F)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "е", "<Plug>(clever-f-t)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "Е", "<Plug>(clever-f-T)", mode = { "n", "x", "o" }, desc = "clever-f" },
		{ "<Leader>ак", "<Plug>(clever-f-reset)", desc = "clever-f reset" },
	},
}
