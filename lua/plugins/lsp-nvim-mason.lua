return {
	"mason-org/mason.nvim",
	cmd = {
		"Mason",
		"MasonUpdate",
		"MasonInstall",
	},
	keys = {
		{ "<Leader>]m", "<CMD>Mason<CR>", desc = "mason: LSP/Linter/Formatter" },
	},
	config = true,
}
-- 'clangd',
-- 'cmake',
-- 'pyright',
-- 'fish_lsp',
-- 'texlab',
-- 'lua_ls'
