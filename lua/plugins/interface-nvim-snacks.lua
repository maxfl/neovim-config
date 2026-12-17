return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	keys = {
		{
			"<C-M-Space>",
			function()
				Snacks.picker()
			end,
			desc = "Snacks picker",
		},
		{
			"<Leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
	},
	---@type snacks.Config
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		bigfile = {
			enabled = true,
		},
		dashboard = {
			enabled = false,
		},
		explorer = {
			enabled = false,
		},
		indent = {
			enabled = true,
			only_current = true,
			char = "┊",
            only_scope = true,
			scope = {
				char = "┊",
				only_current = true,
			},
		},
		input = {
			enabled = true,
		},
		lazygit = {
			enabled = true,
		},
		picker = {
			enabled = true,
		},
		notifier = {
			enabled = true,
		},
		quickfile = {
			enabled = true,
		},
		scope = {
			enabled = false,
		},
		scroll = {
			enabled = false,
		},
		statuscolumn = {
			enabled = false,
		},
		words = {
			enabled = false,
		},
	},
}
