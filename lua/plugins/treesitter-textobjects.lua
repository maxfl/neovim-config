local keys_cfg_short = {
	{ "f", "function" },
	{ "b", "block" },
	{ "@", "function" },
	-- { "c", "comment" },
	{ "C", "class" },
	{ "F", "frame" },
}
local keys_cfg = {}
for _, cfg in ipairs(keys_cfg_short) do
	local key, element = unpack(cfg)
	table.insert(keys_cfg, {
		"a" .. key,
		function()
			require("nvim-treesitter-textobjects.select").select_textobject(
				("@%s.outer"):format(element),
				"textobjects"
			)
		end,
		mode = { "x", "o" },
		desc = ("%s outer"):format(element),
	})
	table.insert(keys_cfg, {
		"i" .. key,
		function()
			require("nvim-treesitter-textobjects.select").select_textobject(
				("@%s.inner"):format(element),
				"textobjects"
			)
		end,
		mode = { "x", "o" },
		desc = ("%s inner"):format(element),
	})
end
return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	dependencies = "nvim-treesitter/nvim-treesitter",
	keys = keys_cfg,
	config = function()
		require("nvim-treesitter.config").setup({
			textobjects = {
				select = {
					-- Automatically jump forward to textobj, similar to targets.vim
					lookahead = true,
					selection_modes = {
						-- You can use the capture groups defined in textobjects.scm
						-- ["@block.outer"] = "b",
						-- ["@frame.outer"] = "F",
						-- ["@call.outer"] = "@",
						-- ["@function.outer"] = "f",
						-- ["@class.outer"] = "c",
					},
				},
			},
		})
	end,
}
