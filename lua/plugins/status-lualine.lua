local my_options = {
	truncate_lsp = true,
	truncate_branch = true,
}
local vimtex_symbols = {
	compilation_continuous = {
		[false] = { "»", "✓", "✗", [0] = "" },
		[true] = { "↻̲", "✓̲", "✗̲", [0] = "_" },
	},
	view = {
		[true] = { [false] = "m̲", [true] = "l̲" },
		[false] = { [false] = "m", [true] = "l" },
	},
	draft = "↯",
}
if vim.env.TERM ~= "xterm-kitty" then
	vimtex_symbols.compilation_continuous[true] = { "̲↻", "̲✓", "̲✗", [0] = "_" }
	vimtex_symbols.view[true] = { [false] = "̲m", [true] = "̲l" }
end

local function status_vimtex()
	local status = {}

	local bvimtex = vim.b.vimtex
	if not bvimtex then
		return ""
	end

	local vt_local = vim.b.vimtex_local
	local is_local = vt_local and vt_local.active == 1 and true or false
	local viewer = bvimtex.viewer
	local viewer_started = viewer and viewer.started and true or viewer.xwin_id ~= 0
	table.insert(status, vimtex_symbols.view[viewer_started][is_local])

	local compiler = bvimtex.compiler
	if compiler then
		table.insert(status, vimtex_symbols.compilation_continuous[compiler.continuous == 1][compiler.status])
	end

	if #status == 0 then
		return ""
	end

	return table.concat(status)
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = "kyazdani42/nvim-web-devicons",
	enabled = true,
	lazy = false,
	config = function()
		local function status_keymap()
			return vim.o.iminsert > 0 and vim.o.keymap:sub(1, 2) or ""
		end
		local function status_spell()
			return vim.o.spell and "¶" or ""
		end

		local function paste()
			return vim.o.paste and "PASTE" or ""
		end

		theme = "auto"
		require("lualine").setup({
			options = {
				theme = theme,
				disabled_buftypes = { "nofile" },
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},
			extensions = {
				"lazy",
				"man",
				"mason",
				"mundo",
				"symbols-outline",
				"toggleterm",
				"trouble",
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(str)
							return str:sub(1, 1)
						end,
						padding = 0,
					},
					status_keymap,
					{
						paste,
						color = { fg = "red", gui = "bold" },
					},
				},
				lualine_b = {
					{
						"branch",
						fmt = function(str)
							if my_options.truncate_branch then
								return (str:gsub("^[^/]+/", "←"))
							else
								return str
							end
						end,
						cond = function(str)
							return str ~= "main"
						end,
						on_click = function()
							my_options.truncate_branch = not my_options.truncate_branch
						end,
					},
					"diff",
					"diagnostics",
				},
				lualine_c = {
					{
						"filename",
						path = 1,
						-- shorting_target = 0
					},
				},
				lualine_x = {
					{
						status_vimtex,
						cond = function()
							return vim.o.filetype == "tex"
						end,
						on_click = function()
							vim.cmd.VimtexView()
						end,
					},
					{
						"encoding",
						cond = function()
							return vim.o.fileencoding ~= "utf-8"
						end,
					},
					{
						"fileformat",
						cond = function()
							return vim.o.fileformat ~= "unix"
						end,
					},
					"filetype",
					status_spell,
					{
						"lsp_status",
						fmt = function(str)
							if my_options.truncate_lsp then
								local elements = vim.split(str, " ")
								local returned_elements = elements
								if #elements > 1 then
									returned_elements = { elements[1] }
									local last = elements[#elements]
									local n = #elements - 1
									if vim.api.nvim_strwidth(last) == 1 then
										n = n - 1
										table.insert(returned_elements, " " .. last)
									end
									if n > 0 then
										table.insert(returned_elements, 2, ("+%d"):format(n))
									end
								end
								return table.concat(returned_elements)
							else
								return str
							end
						end,
						on_click = function()
							my_options.truncate_lsp = not my_options.truncate_lsp
						end,
					},
				},
			},
			inactive_sections = {
				lualine_c = {
					{
						"filename",
						path = 1,
						-- shorting_target = 0
					},
				},
			},
		})

		vim.api.nvim_create_autocmd("UIEnter", {
			pattern = "*",
			callback = function()
				pcall(function()
					require("lualine").setup({ options = { theme = theme } })
				end)
			end,
		})
	end,
}
