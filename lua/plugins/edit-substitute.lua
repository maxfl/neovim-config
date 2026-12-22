return {
	"gbprod/substitute.nvim",
	keys = {
		{
			"S",
			function()
				require("substitute").operator()
			end,
			noremap = true,
			mode = "n",
		},
		{
			"SS",
			function()
				require("substitute").line()
			end,
			noremap = true,
			mode = "n",
		},
		{
			"S",
			function()
				require("substitute").visual()
			end,
			noremap = true,
			mode = "x",
		},
		{
			"<leader>s",
			function()
				require("substitute.range").operator()
			end,
			noremap = true,
			mode = "n",
		},
		{
			"<leader>s",
			function()
				require("substitute.range").visual()
			end,
			noremap = true,
			mode = "x",
		},
		{
			"<leader>ss",
			function()
				require("substitute.range").word()
			end,
			noremap = true,
			mode = "n",
		},
		{
			"X",
			function()
				require("substitute.exchange").visual()
			end,
			noremap = true,
			mode = "x",
		},
		{
			"<Leader>x",
			function()
				require("substitute.exchange").operator()
			end,
			noremap = true,
			mode = "n",
		},
		{
			"<Leader>xx",
			function()
				require("substitute.exchange").line()
			end,
			noremap = true,
			mode = "n",
		},
		{
			"<Leader>xc",
			function()
				require("substitute.exchange").cancel()
			end,
			noremap = true,
			mode = "n",
		},
	},
	config = true,
}
