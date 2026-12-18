return {
	"inkarkat/vim-EnhancedJumps",
	dependencies = "inkarkat/vim-ingo-library",
	keys = {
		{ "<C-M-n>", "<Plug>EnhancedJumpsRemoteOlder", desc = "Enhanced jump older" },
		{ "<C-M-p>", "<Plug>EnhancedJumpsRemoteNewer", desc = "Enhanced jump newer" },
	},
	config = function()
		vim.g.EnhancedJumps_CaptureJumpMessages = false
	end,
}
