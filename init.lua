local vim = vim

local noremap = { noremap = true }
local noremap_silent = { noremap = true, silent = true }
local emptyopts = {}
vim.g["&packpath"] = vim.g["&runtimepath"]

vim.cmd.syntax("on")
vim.cmd.filetype("on")

-- Options
-- GUI
vim.opt.guifont = {
	"MesloLGS NF:h12",
	"MesloLGSDZ Nerd Font Mono:h12",
	"Monospace:h12",
	"Mono:h12",
}

-- Behaviour
vim.opt.autowrite = true
vim.opt.autoread = true

if vim.o.history < 1000 then
	vim.opt.history = 1000
end

vim.o.shada = vim.o.shada:gsub("'%d+", "'1000")

-- Stop insert of focus lost
vim.cmd([[
    function s:AutoStopInsert()
        if &buftype!="terminal"
            stopinsert
        endif
    endfunction

    augroup focuscontrol
        au!
        au FocusLost,TabLeave * call s:AutoStopInsert()
    augroup END
]])

-- Interface
vim.opt.background = "light"
vim.opt.hidden = true
vim.opt.termguicolors = true
vim.opt.switchbuf = { "useopen", "usetab", "newtab" }
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
-- set.guicursor = "n-v-c-sm:hor80,i-ci-ve:ver25,r-cr-o:hor20,t:block-blinkon500-blinkoff500-TermCursor"
-- set.fillchars:append {vert='│', fold='—', stlnc='_'}
vim.opt.fillchars:append({ vert = "┊" })
vim.opt.listchars:append({ eol = "↪", multispace = "_", leadmultispace = " " })
vim.opt.list = true
-- set.listchars:append{tab='>-', trail='-', extends='>', precedes='<', nbsp='+'}
-- vim.cmd[[let &listchars = "tab:\u21e5.,trail:\u2423,extends:\u21c9,precedes:\u21c7,nbsp:\u26ad"]]

-- Splitting and field of view
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.scrolloff = 3
vim.opt.sidescrolloff = 5
vim.opt.sidescroll = 5

-- breaks and wraps
vim.opt.wrap = false
vim.opt.linebreak = true
vim.opt.colorcolumn = "+1"
vim.opt.showbreak = "↪"
vim.opt.cpoptions:append("n") -- show break on a numberline

vim.opt.formatoptions:append("ro")

-- indentation
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 2
vim.opt.cino:append({ "g0", "i0", "(0" })
vim.opt.cinkeys:remove("0#")
vim.opt.autoindent = true
vim.opt.breakindent = true
vim.opt.breakindentopt:append({ "shift:-1", "min:50" })

-- editing
-- set.joinspaces=false

-- completion
vim.opt.complete:append("k")
vim.opt.completeopt:remove("preview")
vim.opt.completeopt:append("noinsert")
vim.opt.completeopt:append("menuone")
-- set.completeopt:append 'longest'
vim.cmd([[au FileType * exe('setl dict+='.$VIMRUNTIME.'/syntax/'.&filetype.'.vim')]])

-- diagonstics
vim.diagnostic.config({
	virtual_text = true,
	float = {
		border = "rounded", -- or "single", "double", "shadow", "none"
	},
})
vim.keymap.set("n", "<leader>de", function()
	vim.diagnostic.open_float({ scope = "line" })
end, { noremap = true, silent = true })

-- folds
vim.opt.foldopen:append("jump")
vim.opt.foldenable = false

-- pairs, brackets, etc
vim.opt.showmatch = true

-- cursor
vim.opt.virtualedit = { "onemore", "block" }

-- search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.grepprg = "grep -nH $*"

-- spelling
vim.opt.spelllang = { "en", "ru_yo" }
vim.opt.spellcapcheck = vim.o.spellcapcheck:sub(1, 1) .. vim.o.spellcapcheck:sub(3) -- remove . from matching
vim.opt.keymap = "russian-jcukenwin"
vim.opt.iminsert = 0
vim.opt.imsearch = -1
vim.cmd([[
    augroup forcespellcheck
        au!
        au FileType svn setlocal spell
        au FileType gitcommit setlocal spell
        au FileType vcscommit setlocal spell
    augroup END
]])

vim.keymap.set("n", "<C-S-l>", "<CMD>nohlsearch<CR>", { silent = true, noremap = true })

-- paths
-- set path={'.', '../include', '../inc', '/usr/include'}

-- commandline
vim.opt.wildmode = { "longest", "full" }
vim.opt.wildignorecase = true
vim.opt.wildignore:append({ "*/.git/*", "*/.hg/*", "*/.svn/*", "*/CVS/*" })

-- mouse
vim.opt.mouse = "a"
vim.opt.mousefocus = true
vim.opt.mousemoveevent = true
local mouse_au_group = vim.api.nvim_create_augroup("no_focus_no_mouse", { clear = true })
vim.api.nvim_create_autocmd("FocusLost", {
	group = mouse_au_group,
	callback = function(_)
		vim.opt.mouse = ""
	end,
	desc = "Disable mouse on focus lost",
})
vim.api.nvim_create_autocmd("FocusGained", {
	group = mouse_au_group,
	callback = function(_)
		vim.opt.mouse = "a"
	end,
	desc = "Enable mouse on focus gained",
})

require("maxfl.keymaps")

-- filetype
vim.g.load_doxygen_syntax = true
vim.g.tex_flavor = "latex"
vim.g.tex_conceal = "abdmg"
vim.cmd([[
            augroup filetypeextra
                au!
                au BufNewFile,BufRead *.wiki set shiftwidth=2
                au BufNewFile,BufRead *.bbx,*.cbx,*.lbx setf tex
            augroup END
        ]])

vim.opt.commentstring = "#%s"
vim.opt.cpoptions:append("d") -- ./ in tags means current directory

-- Diff selection
vim.keymap.set({ "n", "x" }, "D", "<nop>", emptyopts)
vim.keymap.set("n", "Dp", ":.diffput<CR>", emptyopts)
vim.keymap.set("n", "Do", ":.diffget<CR>", emptyopts)
vim.keymap.set("x", "Dp", ":diffput<CR>", emptyopts)
vim.keymap.set("x", "Do", ":diffget<CR>", emptyopts)
vim.keymap.set("n", "<leader>dU", "<CMD>Diffupdate<CR>", { silent = true })
vim.keymap.set("n", "<leader>du", "<CMD>diffupdate<CR>", { silent = true })

-- Clipboard mappings
-- Make x, d and dd delete with no register
vim.keymap.set("n", "x", '"_x', noremap_silent)
vim.keymap.set("x", "x", '"_x', noremap_silent)
vim.keymap.set("n", "d", '"_d', noremap_silent)
vim.keymap.set("x", "d", '"_d', noremap_silent)
vim.keymap.set("n", "dd", '"_dd', noremap_silent)
vim.keymap.set("n", "ч", '"_x', noremap_silent)
vim.keymap.set("x", "ч", '"_x', noremap_silent)
vim.keymap.set("n", "в", '"_d', noremap_silent)
vim.keymap.set("x", "в", '"_d', noremap_silent)
vim.keymap.set("n", "вв", '"_dd', noremap_silent)

-- use m (move) for deleting with register
vim.keymap.set("n", "m", "d", noremap_silent)
vim.keymap.set("x", "m", "d", noremap_silent)
vim.keymap.set("n", "mm", "dd", noremap_silent)
vim.keymap.set("n", "gm", "m", noremap_silent)
vim.keymap.set("n", "ь", "d", noremap_silent)
vim.keymap.set("x", "ь", "d", noremap_silent)
vim.keymap.set("n", "ьь", "dd", noremap_silent)
vim.keymap.set("n", "пь", "m", noremap_silent)

-- yank mouse selection
vim.keymap.set("v", "<LeftRelease>", '"*ygv', emptyopts)

-- select just pasted text
local expr = { noremap = true, expr = true }
vim.keymap.set("n", "viy", [['`['.strpart(getregtype(), 0, 1).'`]']], expr)

-- Motions
vim.keymap.set("x", ">", ">gv", noremap_silent)
vim.keymap.set("x", "<", "<gv", noremap_silent)

vim.keymap.set({ "n" }, "^", "g^", noremap_silent)
vim.keymap.set({ "n" }, "$", "g$", noremap_silent)
vim.keymap.set({ "n" }, "0", "g0", noremap_silent)
vim.keymap.set({ "n" }, "g0", "0", noremap_silent)
vim.keymap.set({ "n" }, "g^", "^", noremap_silent)
vim.keymap.set({ "n" }, "g$", "$", noremap_silent)
vim.keymap.set({ "n", "x" }, "j", "gj", noremap_silent)
vim.keymap.set({ "n", "x" }, "k", "gk", noremap_silent)
vim.keymap.set({ "n", "x" }, "gj", "j", noremap_silent)
vim.keymap.set({ "n", "x" }, "gk", "k", noremap_silent)
vim.keymap.set({ "n", "x" }, "о", "gj", noremap_silent)
vim.keymap.set({ "n", "x" }, "л", "gk", noremap_silent)
vim.keymap.set({ "n", "x" }, "по", "j", noremap_silent)
vim.keymap.set({ "n", "x" }, "пл", "k", noremap_silent)

vim.keymap.set({ "n" }, "o", "g$a<CR>", noremap_silent)

-- Pairs
vim.keymap.set("i", "<M-Space>", "<Space><Space><Left>", noremap) -- make space before and after
vim.keymap.set("i", "<S-Space>", "<Space><Space><Left>", noremap) -- make space before and after
vim.keymap.set("i", "<M-BS>", "<BS><Del>", noremap) -- remove symbol before and after

-- Commands
-- Disable ex mode
-- map("n", "Q", "<nop>", noremap)
vim.keymap.set("i", "<T-F12>", "<nop>", noremap)
vim.keymap.set("i", "<F12>", "<nop>", noremap)

-- Save
vim.keymap.set("n", "Q", "<CMD>w!<CR>", noremap)
vim.keymap.set("n", "<F2>", "<CMD>w<CR>", noremap)
vim.keymap.set("i", "<F2>", "<CMD>w<CR>gi", noremap)
vim.keymap.set("i", "<S-F2>", "<CMD>w!<CR>gi", noremap)

-- Edit new file based on a word under cursor
vim.keymap.set("n", "<Leader>gf", "<CMD>e <cfile><CR>", noremap)
vim.keymap.set("n", "<Leader>gF", "<CMD>tabe <cfile><CR>", noremap)

-- :commands
vim.keymap.set("n", "<Leader>:e", [[':edit '.expand("%:h")]], expr)
vim.keymap.set("n", "<Leader>:s", [[':saveas '.expand("%")]], expr)
vim.keymap.set("n", "<Leader>:S", [[':saveas '.expand("%:h")]], expr)
vim.keymap.set("n", "<Leader>:w", [[':write '.expand("%")]], expr)
vim.keymap.set("n", "<Leader>:W", [[':write '.expand("%:h")]], expr)
vim.keymap.set("n", "<Leader>!s", [[':saveas! '.expand("%")]], expr)
vim.keymap.set("n", "<Leader>!S", [[':saveas! '.expand("%:h")]], expr)
vim.keymap.set("n", "<Leader>!w", [[':write! '.expand("%")]], expr)
vim.keymap.set("n", "<Leader>!W", [[':write! '.expand("%:h")]], expr)
vim.keymap.set("n", "<Leader>:r", function()
	vim.cmd.restart()
end, { desc = "restart" })
vim.keymap.set("n", "<Leader>:e", [[':edit '.expand("%:h")]], expr)

-- command line
vim.keymap.set("c", "<c-h>", "<left>", noremap)
vim.keymap.set("c", "<c-j>", "<down>", noremap)
vim.keymap.set("c", "<c-k>", "<up>", noremap)
vim.keymap.set("c", "<c-l>", "<right>", noremap)
vim.keymap.set("c", "<c-a>", "<home>", noremap)
vim.keymap.set("c", "<c-e>", "<end>", noremap)
vim.keymap.set("c", "<c-x>", "<del>", noremap)
vim.keymap.set("c", "<c-d>", "<bs>", noremap)

-- Shell
-- vim.env.SHLVL = tostring(vim.env.SHLVL and vim.env.SHLVL - 1 or 0) -- Reduce SHLVL

-- Plugins
-- require 'packer_cfg.packer'
require("lazy_cfg")
