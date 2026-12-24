return {
	"rachartier/tiny-glimmer.nvim",
	event = "VeryLazy",
	priority = 10, -- Low priority to catch other plugins' keybindings
	opts = {
		overwrite = {
			undo = {
				enabled = true,
			},
			redo = {
				enabled = true,
			},
		},
		-- Special animation presets
		-- presets = {
		-- 	-- Pulsar-style cursor highlighting on specific events
		-- 	pulsar = {
		-- 		enabled = true,
		-- 		on_events = { "WinEnter" },
		-- 		default_animation = {
		-- 			name = "pulse",
		-- 			settings = {
		-- 				max_duration = 2000,
		-- 				min_duration = 2000,
		-- 				from_color = "DiffDelete",
		-- 				-- to_color = "Normal",
		-- 			},
		-- 		},
		-- 	},
		-- },
	},
}
