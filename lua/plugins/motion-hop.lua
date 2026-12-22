--
-- Clever jump
--
return {
	"smoka7/hop.nvim",
	cmd = {
		"HopChar1",
		"HopChar1BC",
		"HopLineAC",
		"HopLineBC",
		"HopLineMW",
		"HopNodes",
		"HopPattern",
		"HopPatternBC",
		"HopWord",
		"HopWordBC",
	},
	keys = {
		{ "<Leader>m?", "<CMD>HopPattern<CR>", desc = "pattern" },
		{ "<Leader>m/", "<CMD>HopPatternBC<CR>", desc = "pattern (back)" },
		{ "<Leader>mf", "<CMD>HopChar1<CR>", desc = "char" },
		{ "<Leader>mF", "<CMD>HopChar1BC<CR>", desc = "char (back)" },
		{ "<Leader>mk", "<CMD>HopLineBC<CR>", desc = "line (back)" },
		{ "<Leader>mj", "<CMD>HopLineAC<CR>", desc = "line" },
		{ "<Leader>ml", "<CMD>HopLineMW<CR>", desc = "line MW" },
		{ "<Leader>mn", "<CMD>HopNodes<CR>", desc = "nodes" },
		{ "<Leader>mw", "<CMD>HopWord<CR>", desc = "word" },
		{ "<Leader>mW", "<CMD>HopWordBC<CR>", desc = "word (back)" },
		{ "<Leader>K", "<CMD>HopLineBC<CR>", desc = "line (back)" },
		{ "<Leader>J", "<CMD>HopLineAC<CR>", desc = "line" },
	},
	opts = { keys = "etovxqpdygfblzhckisuran" },
}
