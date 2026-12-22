local my_options = {
	truncate_lsp = true,
	truncate_branch = true,
}

return {
	"nvim-lualine/lualine.nvim",
	dependencies = "kyazdani42/nvim-web-devicons",
	enabled = true,
	lazy = false,
	config = function()
		local function keymap()
			return vim.o.iminsert > 0 and vim.o.keymap:sub(1, 2) or ""
		end

		local function paste()
			return vim.o.paste and "PASTE" or ""
		end

		local function vimtex()
			local status = {}

			local vt_local = vim.b.vimtex_local
			local is_local = vt_local and vt_local.active == 1
			local vimtex = vim.b.vimtex
			if vimtex then
				local viewer = vimtex.viewer
				if viewer and viewer.started then
					-- table.insert(status, "v")
					-- table.insert(status, is_local and "L" or "M")
					table.insert(status, is_local and "̲l" or "̲m")
				else
					table.insert(status, is_local and "l" or "m")
				end

				local compiler = vimtex.compiler
				if compiler then
					if compiler.continuous == 1 then
						-- local symbols = { "↻", "✓", "✗", [0]="_" }
						-- local symbols = { "↻", "☑", "☒", [0]="☐" }
						-- local symbols = { "↻", "☑", "☒", [0]="☐" }
						-- local symbols = { "↻", "̲✓", "̲✗", [0]="_" }
						local symbols = { "̲↻", "̲✓", "̲✗", [0] = "_" }
						table.insert(status, symbols[compiler.status])
					else
						if compiler.status > 0 then
							local symbols = { "»", "✓", "✗" }
							table.insert(status, symbols[compiler.status])
						end
					end
				end
			end

			if #status == 0 then
				return ""
			end

			-- table.insert(status, 1, "")
			-- table.insert(status, 1, "{")
			-- table.insert(status, "}")

			return table.concat(status)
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
					},
					keymap,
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
                        end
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
						vimtex,
						cond = function()
							return vim.o.filetype == "tex"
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
					{
						"lsp_status",
						fmt = function(str)
							if my_options.truncate_lsp then
								local elements = {}
								for element in str:gmatch("%S+") do
									table.insert(elements, element)
								end
								local returned_elements = elements
								if #elements > 1 then
									returned_elements = { elements[1] }
									local last = elements[#elements]
									local n = #elements - 1
									if vim.api.nvim_strwidth(last) == 1 then
										n = n - 1
										table.insert(returned_elements, " "..last)
									end
                                    if n>0 then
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
