return {
	"MagicDuck/grug-far.nvim",
	-- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
	-- additional lazy config to defer loading is not really needed...
	keys = {
		{
			"<Leader>fg",
			function()
				require("grug-far").open()
			end,
			desc = "grug-far",
		},
	},
	config = true,
}
