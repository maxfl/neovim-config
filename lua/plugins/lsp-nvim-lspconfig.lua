return {
	"neovim/nvim-lspconfig",
	dependencies = "williamboman/mason-lspconfig.nvim",
	lazy = false,
	keys = {
		{
			"<leader>uL",
			"<CMD>LspRestart<CR>",
			desc = "LspRestart",
		},
	},
}
