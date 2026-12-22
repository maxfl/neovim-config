--
-- Clever jump
--
return {
	"smoka7/hop.nvim",
	cmd = {
		"HopChar1",
		"HopChar1BC",
		"HopLineAC",
		"HopLine",
		"HopLineBC",
		"HopLineMW",
		"HopNodes",
		"HopPattern",
		"HopPatternBC",
		"HopWord",
		"HopWordBC",
	},
	keys = {
		{ "<Leader>k?", "<CMD>HopPattern<CR>", desc = "pattern" },
		{ "<Leader>k/", "<CMD>HopPatternBC<CR>", desc = "pattern (back)" },
		-- { "<Leader>mf", "<CMD>HopChar1<CR>", desc = "char" },
		-- { "<Leader>mF", "<CMD>HopChar1BC<CR>", desc = "char (back)" },
		{ "<Leader>kk", "<CMD>HopLineBC<CR>", desc = "line (back)" },
		{ "<Leader>kj", "<CMD>HopLineAC<CR>", desc = "line" },
		-- { "<Leader>ml", "<CMD>HopLineMW<CR>", desc = "line MW" },
		{ "<Leader>kn", "<CMD>HopNodes<CR>", desc = "nodes" },
		-- { "<Leader>mw", "<CMD>HopWord<CR>", desc = "word" },
		-- { "<Leader>mW", "<CMD>HopWordBC<CR>", desc = "word (back)" },
		-- { "<Leader>K", "<CMD>HopLineBC<CR>", desc = "line (back)" },
		-- { "<Leader>J", "<CMD>HopLineAC<CR>", desc = "line" },
		{ "<Leader>kl", "<CMD>HopLine<CR>", desc = "line" },
	},
	opts = { keys = "etovxqpdygfblzhckisuran" },
}
