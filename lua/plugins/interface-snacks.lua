return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	keys = {
		{"<C-M-Space>", function()Snacks.picker()end, desc = "Snacks pickers"},
		{"<C-Space>", function()Snacks.picker.buffers()end, desc = "Snacks buffers"},
		{"<C-p>", function()Snacks.picker.smart()end, desc = "Snacks smart"},
		{"<Leader>]c", function()Snacks.picker.commands()end, desc = "Snacks commands"},
		{"<Leader>]p", function()Snacks.picker.pickers()end, desc = "Snacks pickers"},
		{"<Leader>]k", function()Snacks.picker.keymaps()end, desc = "Snacks keymaps"},
		{"<Leader>]o", function()Snacks.picker.recent()end, desc = "Snacks recent"},
		{"<Leader>]r", function()Snacks.picker.registers()end, desc = "Snacks registers"},
		{"<Leader>]l", function()Snacks.picker.lines()end, desc = "Snacks lines"},
		{"<Leader>]f", function()Snacks.picker.files()end, desc = "Snacks files"},
		{"<Leader>]g", function()Snacks.picker.grep()end, desc = "Snacks grep"},
		{"<Leader>]G", function()Snacks.picker.grep_buffers()end, desc = "Snacks grep buffers"},
		{"<Leader>]v", function()Snacks.picker.vimtex_toc()end, desc = "Snacks vimtex", ft = "tex"},
		{"<Leader>gg", function()Snacks.lazygit()end, desc = "Lazygit"},
		{"<M-S-w>", function()Snacks.bufdelete.delete()end, silent = true},
		{"<M-C-w>", "<CMD>bdelete<CR>", silent = true},
	},
	config = function()
		require("snacks").setup({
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
				-- -- filter for buffers to enable indent guides
				-- ---@param buf number
				-- ---@param win number
				-- filter = function(buf, win)
				-- 	return vim.g.snacks_indent ~= false and vim.b[buf].snacks_indent ~= false and vim.bo[buf].buftype == ""
				-- end,
			},
			input = {
				enabled = false,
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
			toggle = {
				enabled = true,
			},
			words = {
				enabled = false,
			},
		})
		vim.api.nvim_create_autocmd("VimEnter", {
			group = vim.api.nvim_create_augroup("SnacksIndentFirstBuffer", { clear = true }),
			callback = function()
				vim.schedule(function()
					Snacks.indent.enable()
				end)
			end,
		})
	end,
}
