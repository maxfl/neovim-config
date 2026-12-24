return {
	"rachartier/tiny-glimmer.nvim",
	event = "VeryLazy",
	priority = 10, -- Low priority to catch other plugins' keybindings
	opts = {
		overwrite = {
			undo = {
				enabled = true,
				settings = {
					max_duration = 1000,
					min_duration = 1000,
				},
			},
			redo = {
				enabled = true,
				settings = {
					max_duration = 1000,
					min_duration = 1000,
				},
			},
		},
		-- Special animation presets
		presets = {
			-- Pulsar-style cursor highlighting on specific events
			pulsar = {
				enabled = true,
				on_event = { "FocusGained" },
				default_animation = {
					name = "bounce",
					settings = {
						max_duration = 1000,
						min_duration = 1000,
						oscillation_count = 2,
						to_color = "Visual",
						from_color = "Normal",
					},
				},
			},
		},
	},
}
