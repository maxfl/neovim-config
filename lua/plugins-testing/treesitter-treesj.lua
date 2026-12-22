--
-- Split and  join blocks of code
--
return {
	"Wansmer/treesj",
	keys = {
		{
			"<leader><S-,>",
			function()
				require("treesj").toggle()
			end,
			desc = "split/join arguments (treesj)",
		},
	},
	opts = {
		use_default_keymaps = false,
	},
}
