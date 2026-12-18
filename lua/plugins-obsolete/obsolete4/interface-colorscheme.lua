local function user_au_on_dark()
	if vim.o.background == "dark" then
		vim.g.material_style = "oceanic"
		vim.cmd.colorscheme("material")
	end
end

local function user_au_on_light()
	if vim.o.background == "light" then
		vim.g.material_style = "lighter"
		vim.cmd.colorscheme("material")
	end
end

return {
	{
		"marko-cerovac/material.nvim",
		priority = 1000,
		config = function()
			require("material").setup({
				-- popup_menu='colorful',
				-- italics = {
				--     keywords = true
				-- },
				styles = {
					keywords = {
						italic = true,
					},
				},
				custom_highlights = {
					-- LineNr    = {bg='black'},
					-- Pmenu     = {bg='#808080'},
					-- VertSplit = {bg='#808080'},
					-- DiffChange= {bg='#13191C'}
				},
				disable = {
					borders = false,
				},
			})
			-- vim.api.nvim_create_augroup("background", { clear = false })
			-- vim.api.nvim_create_autocmd("OptionSet", {
			-- 	group = "background",
			-- 	pattern = "background",
			-- 	callback = user_au_on_dark,
			-- })
			-- user_au_on_dark()
			--          vim.g.material_style = "lighter"
			-- vim.cmd.colorscheme("material")
		end,
	},
	{
		"oskarnurm/koda.nvim",
		lazy = false, -- make sure we load this during startup if it is your main colorscheme
		priority = 1000, -- make sure to load this before all the other start plugins
		config = function()
			require("koda").setup({
                theme = { dark = "moss", light = "glade" },
                transparent = true
            })
			vim.cmd("colorscheme koda")
		end,
	},
}
